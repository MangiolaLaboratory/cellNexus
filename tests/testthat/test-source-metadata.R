library(dplyr)

test_that("package_hta_metadata() joins HTAN tables and renames harmonised columns", {
  clickhouse_files <- file.path(
    get_default_cache_dir(),
    "hta_source",
    c(
      "files_metadata_scRNAseq_synapse_level3_4.tsv",
      "samples_metadata_scRNAseq_synapse_level3_4.tsv",
      "donors_metadata_scRNAseq_synapse_level3_4.tsv"
    )
  )
  skip_if_not(all(file.exists(clickhouse_files)))

  rename_messages <- capture_messages(
    packaged <- cellNexus:::package_hta_metadata(
      cellNexus:::read_hta_portal_tsv(clickhouse_files[[1L]]),
      cellNexus:::read_hta_portal_tsv(clickhouse_files[[2L]]),
      cellNexus:::read_hta_portal_tsv(clickhouse_files[[3L]])
    )
  )
  expect_false(any(grepl("is renamed to", rename_messages, fixed = TRUE)))

  expect_true(all(c("sample_id", "donor_id", "center", "sex", "tissue", "assay") %in% names(packaged)))
  expect_false("Participant.ID" %in% names(packaged))
  expect_false("Gender" %in% names(packaged))
  expect_gt(dplyr::n_distinct(packaged$sample_id), 100)
  expect_true(any(grepl("___", packaged$sample_id)))
  expect_true(any(grepl("LinCD38", packaged$sample_id)))
  expect_false(any(duplicated(tolower(names(packaged)))))
  expect_true(all(packaged$assay == "scRNA-seq" | is.na(packaged$assay)))
})

test_that("get_metadata() keeps only harmonised HTA columns and join keys", {
  skip_if_not_installed("arrow")
  cache <- tempfile()
  dir.create(cache)
  on.exit(unlink(cache, recursive = TRUE), add = TRUE)

  path <- file.path(cache, "hta_2026.v0.2.0.parquet")
  arrow::write_parquet(
    tibble::tibble(
      cell_id = 1:2,
      sample_id = c("HTA1_1", "HTA1_1"),
      donor_id = "HTA1",
      atlas_id = "hta_2026/0.4.0",
      file_id_cellNexus_single_cell = "HTA1_1.h5ad",
      file_id_cellNexus_pseudobulk = "HTA1_1.h5ad",
      nfeature_expressed_threshold = c(20, 30),
      `max_lt_10,min_lt_0,rounding_error` = c("0,0,0", "1,0,0"),
      sanity_check_max_lt_10 = c(0L, 1L),
      sanity_check_min_lt_0 = c(0L, 0L),
      sanity_check_rounding_error = c(0L, 0L),
      tissue = "lung",
      Biospecimen.Type = "tissue",
      alive = TRUE
    ),
    path
  )

  rename_messages <- capture_messages(
    meta <- get_metadata(
      cloud_metadata = NULL,
      local_metadata = path,
      cache_directory = cache,
      use_cache = FALSE
    )
  )
  expect_true(any(grepl(
    "nfeature_expressed_threshold is renamed to nfeature_expressed_thresh",
    rename_messages,
    fixed = TRUE
  )))
  cols <- colnames(meta)
  expect_true(all(c("cell_id", "sample_id", "donor_id", "atlas_id") %in% cols))
  expect_true("nfeature_expressed_thresh" %in% cols)
  expect_true("max_lt_10,min_lt_0,rounding_error" %in% cols)
  expect_false("max_lt_10" %in% cols)
  expect_false("min_lt_0" %in% cols)
  expect_false("rounding_error" %in% cols)
  expect_false("sanity_check_max_lt_10" %in% cols)
  expect_false("tissue" %in% cols)
  expect_false("Biospecimen.Type" %in% cols)
})

test_that("join_source_metadata() attaches HTA annotations by sample_id", {
  skip_if_not_installed("arrow")
  cache <- tempfile()
  dir.create(cache)
  on.exit(unlink(cache, recursive = TRUE), add = TRUE)

  path <- file.path(cache, "hta_2026.v0.2.0.parquet")
  arrow::write_parquet(
    tibble::tibble(
      cell_id = c(1, 2, 3),
      sample_id = c("s1", "s1", "s2"),
      donor_id = c("d1", "d1", "d2"),
      atlas_id = "hta_2026/0.4.0",
      alive = TRUE
    ),
    path
  )

  meta <- get_metadata(
    cloud_metadata = NULL,
    local_metadata = path,
    cache_directory = cache,
    use_cache = FALSE
  )
  source <- tibble::tibble(
    sample_id = c("s1", "s2"),
    donor_id = c("d1", "d2"),
    tissue = c("lung", "breast"),
    primary_diagnosis = c("adenocarcinoma", "carcinoma")
  )

  rename_messages <- capture_messages(
    joined <- meta |>
      cellNexus:::join_source_metadata(get_source_metadata = list(hta_2026 = source)) |>
      dplyr::collect()
  )
  expect_true(any(grepl(
    "TissueorOrganofOrigin is renamed to tissue",
    rename_messages,
    fixed = TRUE
  )))

  expect_equal(nrow(joined), 3)
  expect_equal(joined$tissue, c("lung", "lung", "breast"))
  expect_true("donor_id_source" %in% names(joined) || "donor_id" %in% names(joined))
  expect_true(all(c("cell_id", "sample_id") %in% names(joined)))
})

test_that("get_hta_metadata() downloads the filtered HTAN tables", {
  skip_if_offline <- function() {
    ok <- tryCatch({
      con <- url("https://humantumoratlas.org/explore", open = "rb")
      close(con)
      TRUE
    }, error = function(e) FALSE)
    if (!ok) skip("HTAN portal is not reachable")
  }
  skip_if_offline()

  cache <- tempfile()
  dir.create(cache)
  on.exit(unlink(cache, recursive = TRUE), add = TRUE)

  rename_messages <- capture_messages(
    hta_source <- cellNexus:::get_hta_metadata(
      cache_directory = cache, use_cache = FALSE
    )
  )
  expect_false(any(grepl("is renamed to", rename_messages, fixed = TRUE)))
  expect_true(all(c("sample_id", "donor_id", "center", "primary_diagnosis") %in% names(hta_source)))
  expect_gt(nrow(hta_source), 100)
  expect_true(file.exists(file.path(
    cache, "hta_source", "files_metadata_scRNAseq_synapse_level3_4.tsv"
  )))
})

test_that("package_tme_metadata() renames source columns and assigns cell_id", {
  cache <- tempfile()
  dir.create(cache)
  on.exit(unlink(cache, recursive = TRUE), add = TRUE)

  csv_path <- file.path(cache, "tme_atlas_human_metadata.csv.gz")
  fixture <- tibble::tibble(
    barcode = c("cellB", "cellA", "cellC"),
    sample = c("s1", "s1", "s2"),
    study = c("ST1", "ST1", "ST2"),
    organ = c("Breast", "Breast", "Lung"),
    cancer = "BRCA",
    site = "tumor",
    nCount_RNA = c(10, 20, 30),
    nFeature_RNA = c(5, 6, 7),
    percent.mt = c(1.1, 2.2, 3.3),
    cellType_fine = c("T cell", "", NA),
    cellType_fine_abbr = c("T", "", NA),
    sorting = "none",
    clinical_stage = c("I", "II", NA),
    treatment_response = "none"
  )
  con <- gzfile(csv_path, open = "wt")
  utils::write.csv(fixture, con, row.names = FALSE, na = "")
  close(con)

  rename_messages <- capture_messages(
    packaged <- cellNexus:::package_tme_metadata(csv_path)
  )
  expect_false(any(grepl("is renamed to", rename_messages, fixed = TRUE)))
  expect_true(all(c(
    "original_cell_id", "sample_id", "dataset_id", "tissue", "cell_id", "cell_type"
  ) %in% names(packaged)))
  expect_false("barcode" %in% names(packaged))
  expect_false("organ" %in% names(packaged))
  expect_equal(
    packaged$cell_id[packaged$sample_id == "s1"][order(packaged$original_cell_id[packaged$sample_id == "s1"])],
    c(1L, 2L)
  )
  expect_equal(packaged$cell_type[packaged$original_cell_id == "cellA"], "Unknown")
  expect_equal(packaged$tissue[packaged$sample_id == "s1"][[1]], "Breast")
})

test_that("get_tme_metadata() does not report column renames", {
  skip_if_not_installed("arrow")
  cache <- tempfile()
  dir.create(cache)
  on.exit(unlink(cache, recursive = TRUE), add = TRUE)

  packaged_dir <- file.path(cache, "tme_source")
  dir.create(packaged_dir)
  arrow::write_parquet(
    tibble::tibble(
      sample_id = "s1",
      cell_id = 1L,
      original_cell_id = "cellA",
      tissue = "Breast",
      cell_type = "T cell"
    ),
    file.path(packaged_dir, "tme_source_metadata.parquet")
  )

  rename_messages <- capture_messages(
    cellNexus:::get_tme_metadata(cache_directory = cache)
  )
  expect_false(any(grepl("is renamed to", rename_messages, fixed = TRUE)))
})

test_that("download_tme_source_metadata() notes that Zenodo is hosted at CERN", {
  cache <- tempfile()
  dir.create(cache)
  on.exit(unlink(cache, recursive = TRUE), add = TRUE)

  local_mocked_bindings(
    sync_remote_file = function(...) invisible(NULL),
    .package = "cellNexus"
  )
  download_messages <- capture_messages(
    cellNexus:::download_tme_source_metadata(cache)
  )
  expect_true(any(grepl(
    "Zenodo is hosted at CERN in Switzerland",
    download_messages,
    fixed = TRUE
  )))
})

test_that("join_source_metadata() attaches TME annotations by sample_id and cell_id", {
  skip_if_not_installed("arrow")
  cache <- tempfile()
  dir.create(cache)
  on.exit(unlink(cache, recursive = TRUE), add = TRUE)

  path <- file.path(cache, "scTME_metadata.v0.1.0.parquet")
  arrow::write_parquet(
    tibble::tibble(
      cell_id = c(1L, 2L, 1L),
      sample_id = c("s1", "s1", "s2"),
      dataset_id = c("ST1", "ST1", "ST2"),
      atlas_id = "scTME_2026/0.1.0",
      alive = TRUE
    ),
    path
  )

  meta <- get_metadata(
    cloud_metadata = NULL,
    local_metadata = path,
    cache_directory = cache,
    use_cache = FALSE
  )
  source <- tibble::tibble(
    sample_id = c("s1", "s1", "s2"),
    cell_id = c(1L, 2L, 1L),
    original_cell_id = c("cellA", "cellB", "cellC"),
    tissue = c("Breast", "Breast", "Lung"),
    cell_type = c("T cell", "B cell", "Epithelial"),
    cancer = c("BRCA", "BRCA", "LUAD")
  )

  rename_messages <- capture_messages(
    joined <- meta |>
      cellNexus:::join_source_metadata(get_source_metadata = list(scTME_2026 = source)) |>
      dplyr::collect()
  )
  expect_true(any(grepl("organ is renamed to tissue", rename_messages, fixed = TRUE)))
  expect_true(any(grepl("cellType_fine is renamed to cell_type", rename_messages, fixed = TRUE)))

  expect_equal(nrow(joined), 3)
  expect_equal(joined$original_cell_id, c("cellA", "cellB", "cellC"))
  expect_equal(joined$cancer, c("BRCA", "BRCA", "LUAD"))
})

test_that("TME rename messages are printed once in the join pipeline", {
  skip_if_not_installed("arrow")
  cache <- tempfile()
  dir.create(cache)
  on.exit(unlink(cache, recursive = TRUE), add = TRUE)

  path <- file.path(cache, "scTME_metadata.v0.2.0.parquet")
  arrow::write_parquet(
    tibble::tibble(
      cell_id = c(1L, 2L, 1L),
      sample_id = c("s1", "s1", "s2"),
      dataset_id = c("ST1", "ST1", "ST2"),
      atlas_id = "scTME_2026/0.1.0",
      alive = TRUE
    ),
    path
  )
  packaged_dir <- file.path(cache, "tme_source")
  dir.create(packaged_dir)
  arrow::write_parquet(
    tibble::tibble(
      sample_id = c("s1", "s1", "s2"),
      cell_id = c(1L, 2L, 1L),
      original_cell_id = c("cellA", "cellB", "cellC"),
      tissue = c("Breast", "Breast", "Lung"),
      cell_type = c("T cell", "B cell", "Epithelial"),
      cancer = c("BRCA", "BRCA", "LUAD")
    ),
    file.path(packaged_dir, "tme_source_metadata.parquet")
  )

  meta <- get_metadata(
    cloud_metadata = NULL,
    local_metadata = path,
    cache_directory = cache,
    use_cache = FALSE
  )
  rename_messages <- capture_messages(
    joined <- meta |>
      cellNexus:::join_source_metadata(
        get_source_metadata = list(
          scTME_2026 = cellNexus:::get_tme_metadata(cache_directory = cache)
        )
      ) |>
      dplyr::collect()
  )

  expect_equal(
    sum(grepl("organ is renamed to tissue", rename_messages, fixed = TRUE)),
    1L
  )
  expect_equal(
    sum(grepl("cellType_fine is renamed to cell_type", rename_messages, fixed = TRUE)),
    1L
  )
  expect_equal(nrow(joined), 3)
})

test_that("join_source_metadata() attaches Census annotations by dataset_id and observation_joinid", {
  skip_if_not_installed("arrow")
  cache <- tempfile()
  dir.create(cache)
  on.exit(unlink(cache, recursive = TRUE), add = TRUE)

  path <- file.path(cache, "hca2024_v2.4.0.parquet")
  arrow::write_parquet(
    tibble::tibble(
      cell_id = c(1L, 2L, 1L),
      observation_joinid = c("obsA", "obsB", "obsC"),
      dataset_id = c("ds1", "ds1", "ds2"),
      sample_id = c("s1", "s1", "s2"),
      donor_id = c("d1", "d1", "d2"),
      atlas_id = "hca_2024",
      alive = TRUE
    ),
    path
  )

  meta <- get_metadata(
    cloud_metadata = NULL,
    local_metadata = path,
    cache_directory = cache,
    use_cache = FALSE
  )
  source <- tibble::tibble(
    dataset_id = c("ds1", "ds1", "ds2"),
    observation_joinid = c("obsA", "obsB", "obsC"),
    donor_id = c("wrong", "wrong", "wrong"),
    tissue = c("lung", "lung", "liver"),
    cell_type = c("B cell", "T cell", "hepatocyte")
  )

  joined <- meta |>
    cellNexus:::join_source_metadata(get_source_metadata = list(hca_2024 = source)) |>
    dplyr::collect()

  expect_equal(nrow(joined), 3)
  expect_equal(joined$tissue, c("lung", "lung", "liver"))
  expect_equal(joined$cell_type, c("B cell", "T cell", "hepatocyte"))
  expect_true("donor_id_source" %in% names(joined))
})

test_that("get_census_metadata() caches a packaged Census parquet", {
  skip_if_not_installed("arrow")
  cache <- tempfile()
  dir.create(cache)
  on.exit(unlink(cache, recursive = TRUE), add = TRUE)

  packaged_dir <- file.path(cache, "census_source")
  dir.create(packaged_dir)
  packaged_path <- file.path(packaged_dir, "census_obs_2024-07-01.parquet")
  arrow::write_parquet(
    tibble::tibble(
      dataset_id = "ds1",
      observation_joinid = "obsA",
      tissue = "lung"
    ),
    packaged_path
  )

  census <- cellNexus:::get_census_metadata(
    census_version = "2024-07-01",
    cache_directory = cache,
    use_cache = TRUE
  )
  expect_true(all(c("dataset_id", "observation_joinid", "tissue") %in% names(census)))
  expect_equal(
    attr(census, "cellnexus_source_parquet", exact = TRUE),
    packaged_path
  )
})

test_that("join_source_metadata() returns prostate metadata unchanged", {
  skip_if_not_installed("arrow")
  cache <- tempfile()
  dir.create(cache)
  on.exit(unlink(cache, recursive = TRUE), add = TRUE)

  path <- file.path(cache, "prostate_metadata.v0.3.4.parquet")
  arrow::write_parquet(
    tibble::tibble(
      cell_id = c(1L, 2L),
      sample_id = c("s1", "s1"),
      dataset_id = c("ds1", "ds1"),
      tissue = c("prostate", "prostate"),
      atlas_id = "prostate_2026"
    ),
    path
  )

  meta <- get_metadata(
    cloud_metadata = NULL,
    local_metadata = path,
    cache_directory = cache,
    use_cache = FALSE
  )
  joined <- meta |>
    cellNexus:::join_source_metadata(get_source_metadata = list(prostate_2026 = NULL)) |>
    dplyr::collect()
  original <- meta |> dplyr::collect()

  expect_equal(names(joined), names(original))
  expect_equal(joined$tissue, original$tissue)
  expect_equal(nrow(joined), 2)
})

test_that("get_metadata_url() returns the published prostate parquet", {
  expect_equal(
    unname(basename(get_metadata_url("prostate_2026"))),
    "prostate_metadata.v0.3.4.parquet"
  )
})

test_that("get_metadata_url() returns the published scTME parquet", {
  expect_equal(
    unname(basename(get_metadata_url("scTME_metadata.v0.2.0.parquet"))),
    "scTME_metadata.v0.2.0.parquet"
  )
  expect_equal(
    unname(basename(get_metadata_url("scTME_2026"))),
    "scTME_metadata.v0.2.0.parquet"
  )
})
