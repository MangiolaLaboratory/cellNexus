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

  result <- get_source_metadata(cache_directory = cache) |> dplyr::collect()
  expect_setequal(result$atlas_id, unname(source_atlas_ids))
  expect_setequal(result$tissue, c(unname(source_census_versions), labels))
  expect_equal(sum(is.na(result$hta_2026_field)), 4)
  expect_equal(result$nfeature_expressed_threshold[!is.na(result$cell_id)], rep(20L, 3))
  expect_false("nfeature_expressed_thresh" %in% names(result))
})

test_that("source joins use release-specific keys and keep unmatched cells", {
  skip_if_not_installed("arrow")
  cache <- tempfile()
  dir.create(cache)
  on.exit(unlink(cache, recursive = TRUE), add = TRUE)
  input <- tibble::tibble(
    atlas_id = c("cellxgene_2024/0.2.0", "hca_2025/0.2.0",
      rep("hta_2026/0.4.0", 3)),
    dataset_id = "dataset",
    observation_joinid = c("obs", "obs", NA, NA, NA),
    cell_id = 1,
    file_id_cellNexus_single_cell = c("file", "file", "file", "other", "absent"),
    tissue = "curated",
    row = seq_len(5)
  )
  path <- file.path(cache, "hta_2026.v0.2.0.parquet")
  hta <- tibble::tibble(
    atlas_id = "hta_2026/0.4.0", cell_id = 1L,
    file_id_cellNexus_single_cell = c("file", "other"),
    tissue = c("hta", "other hta"), hta_field = 42L
  )
  arrow::write_parquet(hta, path)
  testthat::local_mocked_bindings(
    get_census_metadata = function(census_version, observation_ids) {
      expect_identical(observation_ids, "obs")
      arrow::Table$create(
        dataset_id = "dataset", observation_joinid = "obs", tissue = census_version
      )
    }
  )

  input_path <- file.path(cache, "input.parquet")
  arrow::write_parquet(input, input_path)
  metadata <- get_metadata(cloud_metadata = NULL, local_metadata = input_path, use_cache = FALSE)
  small_query <- metadata |>
    dplyr::group_by(.data$atlas_id) |>
    dplyr::slice_min(.data$file_id_cellNexus_single_cell, n = 5L, with_ties = FALSE) |>
    dplyr::ungroup()
  joined <- join_source_metadata(dplyr::group_by(small_query, .data$row), cache)
  expect_s3_class(joined, "tbl_sql")
  expect_identical(dplyr::group_vars(joined), "row")
  result <- joined |> dplyr::arrange(.data$row) |> dplyr::collect()
  expect_equal(result$row, input$row)
  expect_equal(result$tissue, input$tissue)
  expect_equal(result$tissue_source, c("2024-07-01", "2025-11-08", "hta", "other hta", NA))
  expect_equal(result$hta_field, c(NA, NA, 42L, 42L, NA))

  duplicate_cache <- file.path(cache, "duplicates")
  dir.create(duplicate_cache)
  arrow::write_parquet(dplyr::bind_rows(hta, hta[1, ]), file.path(duplicate_cache, basename(path)))
  expect_error(join_source_metadata(metadata, duplicate_cache), "duplicate cell keys")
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

test_that("source lookups use the same cells selected by a random query", {
  skip_if_not_installed("arrow")
  path <- tempfile(fileext = ".parquet")
  on.exit(unlink(path), add = TRUE)
  metadata_rows <- tibble::tibble(
    atlas_id = "hca_2024/0.5.0",
    dataset_id = "dataset",
    observation_joinid = as.character(seq_len(100L))
  )
  arrow::write_parquet(metadata_rows, path)
  testthat::local_mocked_bindings(
    get_census_metadata = function(census_version, observation_ids) {
      arrow::Table$create(
        dataset_id = rep("dataset", length(observation_ids)),
        observation_joinid = observation_ids,
        tissue = rep("blood", length(observation_ids)),
        cell_type = rep("T cell", length(observation_ids))
      )
    }
  )

  metadata <- get_metadata(cloud_metadata = NULL, local_metadata = path)
  annotated <- metadata |>
    dplyr::slice_sample(n = 5L) |>
    join_source_metadata(cache_directory = tempdir()) |>
    dplyr::arrange(.data$observation_joinid)
  result <- dplyr::collect(annotated)

  expect_equal(result$tissue, rep("blood", 5L))
  expect_equal(result$cell_type, rep("T cell", 5L))
  expect_equal(dplyr::collect(annotated), result)
})
