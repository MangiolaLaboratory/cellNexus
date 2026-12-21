test_that("source metadata stacks all five atlases with their source columns", {
  skip_if_not_installed("arrow")
  cache <- tempfile()
  dir.create(cache)
  on.exit(unlink(cache, recursive = TRUE), add = TRUE)
  labels <- c("hta_2026", "prostate_2026", "scTME_2026")
  for (atlas in labels) {
    id <- unname(source_atlas_ids[atlas])
    data <- tibble::tibble(
      atlas_id = id,
      cell_id = 1L,
      file_id_cellNexus_single_cell = "file",
      tissue = atlas
    )
    data[[paste0(atlas, "_field")]] <- TRUE
    data[[if (atlas == "hta_2026") "nfeature_expressed_threshold"
      else "nfeature_expressed_thresh"]] <- 20L
    arrow::write_parquet(data, file.path(cache, source_parquet_files[id]))
  }
  testthat::local_mocked_bindings(
    get_census_metadata = function(census_version, parquet_path) {
      arrow::write_parquet(tibble::tibble(
        dataset_id = "dataset", observation_joinid = "obs", tissue = census_version
      ), parquet_path)
    }
  )

  sources <- get_source_metadata(cache_directory = cache)
  result <- DBI::dbGetQuery(dbplyr::remote_con(sources), dbplyr::sql_render(sources))
  expect_setequal(result$atlas_id, unname(source_atlas_ids))
  expect_setequal(result$tissue, c(unname(source_census_versions), labels))
  expect_equal(sum(is.na(result$hta_2026_field)), 4)
  expect_equal(result$nfeature_expressed_threshold[!is.na(result$cell_id)], rep(20L, 3))
  expect_false("nfeature_expressed_thresh" %in% names(result))
})

test_that("all five sources join lazily with release-specific keys", {
  skip_if_not_installed("arrow")
  cache <- tempfile()
  dir.create(cache)
  on.exit(unlink(cache, recursive = TRUE), add = TRUE)
  input <- tibble::tibble(
    atlas_id = c("cellxgene_2024/0.2.0", "hca_2025/0.2.0",
      "hta_2026/0.4.0", "prostate_2026/0.3.4", "scTME_2026/0.1.0",
      "hta_2026/0.4.0", "hca_2024/0.5.0"),
    dataset_id = c(rep("dataset", 6), "wrong-dataset"),
    observation_joinid = "obs",
    cell_id = 1,
    file_id_cellNexus_single_cell = c(rep("file", 5), "absent", "file"),
    tissue = "curated",
    row = seq_len(7)
  )
  files <- source_metadata_files(names(source_atlas_ids), cache)
  for (i in seq_len(2)) {
    arrow::write_parquet(tibble::tibble(
      dataset_id = "dataset", observation_joinid = "obs", tissue = files$census_version[i]
    ), files$path[i])
  }
  for (i in 3:5) {
    arrow::write_parquet(tibble::tibble(
      atlas_id = files$atlas_id[i], cell_id = 1L,
      file_id_cellNexus_single_cell = "file", tissue = files$atlas_id[i],
      native_annotation = 42L
    ), files$path[i])
  }
  testthat::local_mocked_bindings(
    get_census_metadata = function(...) stop("Census must already be cached")
  )
  path <- file.path(cache, "input.parquet")
  arrow::write_parquet(input, path)
  metadata <- get_metadata(cloud_metadata = NULL, local_metadata = path, use_cache = FALSE)
  con <- dbplyr::remote_con(metadata)

  tables_before <- DBI::dbListTables(con)
  joined <- join_source_metadata(dplyr::group_by(metadata, .data$row), cache)
  expect_s3_class(joined, "tbl_sql")
  expect_identical(dplyr::group_vars(joined), "row")
  expect_identical(DBI::dbListTables(con), tables_before)
  rendered <- dbplyr::sql_render(dplyr::arrange(joined, .data$row))
  expect_length(regmatches(rendered, gregexpr("LEFT JOIN", rendered, fixed = TRUE))[[1L]], 1L)
  expect_length(regmatches(rendered, gregexpr("input.parquet", rendered, fixed = TRUE))[[1L]], 1L)

  result <- DBI::dbGetQuery(con, rendered)
  expect_equal(result$row, input$row)
  expect_equal(result$tissue, input$tissue)
  expect_equal(result$tissue_source, c("2024-07-01", "2025-11-08", input$atlas_id[3:5], NA, NA))
  expect_equal(result$native_annotation, c(NA, NA, 42L, 42L, 42L, NA, NA))
  expect_false(any(startsWith(names(result), ".source_")))

  expect_error(join_source_metadata(metadata, file.path(cache, "missing")), "missing from the cache")
})

test_that("Census cache writes Arrow tables from every iterator batch", {
  skip_if_not_installed("arrow")
  path <- tempfile(fileext = ".parquet")
  on.exit(unlink(path), add = TRUE)
  batches <- list(
    arrow::Table$create(observation_joinid = c("a", "b")),
    arrow::Table$create(observation_joinid = "c")
  )
  index <- 0L
  observations <- list(
    read_next = function() {
      index <<- index + 1L
      batches[[index]]
    },
    read_complete = function() index == length(batches)
  )

  expect_identical(write_census_parquet(observations, path), path)
  expect_identical(arrow::read_parquet(path)$observation_joinid, c("a", "b", "c"))
})

test_that("a sampled input is referenced once and needs only the selected source keys", {
  skip_if_not_installed("arrow")
  cache <- tempfile()
  dir.create(cache)
  on.exit(unlink(cache, recursive = TRUE), add = TRUE)
  source_rows <- tibble::tibble(
    dataset_id = "dataset",
    observation_joinid = as.character(seq_len(100L)),
    tissue = "blood",
    cell_type = "T cell"
  )
  path <- file.path(cache, "input.parquet")
  arrow::write_parquet(dplyr::mutate(
    dplyr::select(source_rows, -dplyr::all_of(c("tissue", "cell_type"))),
    atlas_id = "hca_2024/0.5.0"
  ), path)
  arrow::write_parquet(source_rows, file.path(cache, "census_obs_2024-07-01.parquet"))

  metadata <- get_metadata(cloud_metadata = NULL, local_metadata = path)
  annotated <- metadata |>
    dplyr::slice_sample(n = 5L) |>
    join_source_metadata(cache_directory = cache, atlas = c("census_2024", "cellxgene_2024/0.1.0"))
  sql <- dbplyr::sql_render(annotated)
  expect_length(regmatches(sql, gregexpr("census_obs_2024-07-01.parquet", sql, fixed = TRUE))[[1L]], 1L)
  result <- DBI::dbGetQuery(dbplyr::remote_con(annotated), sql)
  expect_identical(result$tissue, rep("blood", 5L))
  expect_identical(result$cell_type, rep("T cell", 5L))
})
