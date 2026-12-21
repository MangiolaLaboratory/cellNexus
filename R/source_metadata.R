# Census IDs are pinned to the releases used to build cellNexus. Older HCA
# releases used cellxgene_YEAR as the atlas prefix.
source_census_versions <- c(
  census_2024 = "2024-07-01",
  census_2025 = "2025-11-08"
)

source_atlas_ids <- c(
  census_2024 = "hca_2024/0.5.0",
  census_2025 = "hca_2025/0.2.0",
  hta_2026 = "hta_2026/0.4.0",
  prostate_2026 = "prostate_2026/0.3.4",
  scTME_2026 = "scTME_2026/0.1.0"
)

source_parquet_files <- c(
  "hta_2026/0.3.0" = "hta_2026.v0.1.0.parquet",
  "hta_2026/0.4.0" = "hta_2026.v0.2.0.parquet",
  "prostate_2026/0.3.3" = "prostate_metadata.v0.3.3.parquet",
  "prostate_2026/0.3.4" = "prostate_metadata.v0.3.4.parquet",
  "scTME_2026/0.1.0" = "scTME_metadata.v0.1.0.parquet"
)

source_census_version <- function(atlas_id) {
  family <- sub("/.*$", "", atlas_id)
  family <- sub("^(hca|cellxgene)_", "census_", family)
  unname(source_census_versions[family])
}

source_metadata_union <- function(tables) {
  if (length(tables) == 1L) {
    return(tables[[1L]])
  }
  con <- dbplyr::remote_con(tables[[1L]])
  sql <- vapply(tables, function(table) {
    paste0("(", dbplyr::sql_render(table), ")")
  }, character(1))
  dplyr::tbl(con, dbplyr::sql(paste(sql, collapse = "\nUNION ALL BY NAME\n")))
}

source_metadata_table <- function(atlas_id, con, cache_directory,
                                  observation_ids = NULL) {
  census_version <- source_census_version(atlas_id)
  if (!is.na(census_version)) {
    path <- file.path(cache_directory, paste0("census_obs_", census_version, ".parquet"))
    if (file.exists(path) || is.null(observation_ids)) {
      if (!file.exists(path)) {
        get_census_metadata(census_version, parquet_path = path)
      }
      source <- duckdb_read_parquet(con, path)
    } else {
      observations <- get_census_metadata(census_version, observation_ids = observation_ids)
      name <- basename(tempfile("census_obs_"))
      duckdb::duckdb_register_arrow(con, name, observations)
      source <- dplyr::tbl(con, name)
    }

    return(source |>
      dplyr::mutate(
        atlas_id = !!atlas_id,
        observation_joinid = as.character(.data$observation_joinid)
      ))
  }

  filename <- unname(source_parquet_files[atlas_id])
  if (is.na(filename)) {
    cli::cli_abort("No source metadata is registered for atlas {.val {atlas_id}}.")
  }
  path <- file.path(cache_directory, filename)
  if (!file.exists(path)) {
    sync_remote_files(get_metadata_url(filename), path, progress = TRUE)
  }
  source <- duckdb_read_parquet(con, path) |>
    dplyr::filter(.data$atlas_id == !!atlas_id)
  if ("nfeature_expressed_thresh" %in% colnames(source) &&
      !"nfeature_expressed_threshold" %in% colnames(source)) {
    source <- dplyr::rename(source, nfeature_expressed_threshold = "nfeature_expressed_thresh")
  }
  source
}

#' Get source annotations for cellNexus atlases
#'
#' Reads CELLxGENE observations from the pinned Census release. HTA, prostate,
#' and scTME use their existing harmonised Parquet files, including the
#' source-specific annotations retained in those files.
#'
#' @param atlas Character vector of atlas names (`"census_2024"`,
#'   `"census_2025"`, `"hta_2026"`, `"prostate_2026"`, or `"scTME_2026"`)
#'   or versioned `atlas_id` values from [get_metadata()]. Names select the
#'   current cellNexus release. Defaults to all five atlas names.
#' @param cache_directory Directory for source Parquet files. A full Census
#'   snapshot is read in batches and cached there on first use.
#' @param connection Optional DuckDB connection. By default a new in-memory
#'   connection backs the returned query.
#' @return A lazy DuckDB table. Equivalent source columns share a name and
#'   columns absent from a source are `NULL` for that source's rows.
#' @export
#' @examples
#' \dontrun{
#' sources <- get_source_metadata(c("hta_2026", "prostate_2026"))
#' }
get_source_metadata <- function(atlas = names(source_atlas_ids),
                                cache_directory = get_default_cache_dir(),
                                connection = NULL) {
  checkmate::assert_character(atlas, any.missing = FALSE, min.len = 1L)
  aliases <- unname(source_atlas_ids[atlas])
  atlas_ids <- unique(ifelse(is.na(aliases), atlas, aliases))
  if (is.null(connection)) {
    connection <- DBI::dbConnect(duckdb::duckdb(), read_only = TRUE)
  }
  tables <- lapply(atlas_ids, source_metadata_table,
    con = connection, cache_directory = cache_directory
  )
  source_metadata_union(tables)
}

#' Join source annotations to a cellNexus query
#'
#' Joins each atlas release to its corresponding source. Census uses
#' `dataset_id` and `observation_joinid`. Parquet-backed atlases use
#' `file_id_cellNexus_single_cell` and `cell_id`. Keep these keys and
#' `atlas_id` in the input query. All input rows are retained, including cells
#' without source annotations. Repeated source keys for queried cells are an error.
#' The input query is evaluated once into a temporary DuckDB table so that
#' source lookups and joins use the same cells after sampling.
#'
#' @param metadata Lazy DuckDB query returned by [get_metadata()].
#' @inheritParams get_source_metadata
#' @return A lazy DuckDB table. When a source annotation shares an input column
#'   name, the source column gets the suffix `_source`.
#' @export
#' @examples
#' \dontrun{
#' metadata <- get_metadata() |>
#'   dplyr::filter(sample_id == "sample_of_interest") |>
#'   join_source_metadata()
#' }
join_source_metadata <- function(metadata, cache_directory = get_default_cache_dir()) {
  if (!inherits(metadata, "tbl_sql") ||
      !inherits(dbplyr::remote_con(metadata), "duckdb_connection")) {
    cli::cli_abort("{.arg metadata} must be a lazy DuckDB query from {.fun get_metadata}.")
  }
  if (!"atlas_id" %in% colnames(metadata)) {
    cli::cli_abort("{.arg metadata} must include {.field atlas_id}.")
  }

  grouping <- dplyr::group_vars(metadata)
  input_metadata <- metadata |>
    dplyr::ungroup() |>
    dplyr::compute()
  con <- dbplyr::remote_con(input_metadata)
  atlas_ids <- input_metadata |>
    dplyr::distinct(.data$atlas_id) |>
    dplyr::pull("atlas_id")
  if (anyNA(atlas_ids)) {
    cli::cli_abort("{.field atlas_id} must be present for every input row.")
  }
  if (!length(atlas_ids)) {
    return(metadata)
  }

  tables <- lapply(atlas_ids, function(atlas_id) {
    input <- input_metadata |> dplyr::filter(.data$atlas_id == !!atlas_id)
    census <- !is.na(source_census_version(atlas_id))
    keys <- if (census) {
      c("atlas_id", "dataset_id", "observation_joinid")
    } else {
      c("atlas_id", "file_id_cellNexus_single_cell", "cell_id")
    }
    missing_keys <- setdiff(keys, colnames(input))
    if (length(missing_keys)) {
      cli::cli_abort("Atlas {.val {atlas_id}} requires metadata column{?s} {.field {missing_keys}}.")
    }

    observation_ids <- NULL
    if (census) {
      # Pull a bounded set of IDs for small queries to avoid caching the full
      # snapshot just to annotate a subset. Census soma_joinid is a different ID.
      ids <- input |>
        dplyr::filter(!is.na(.data$observation_joinid)) |>
        dplyr::distinct(.data$observation_joinid) |>
        utils::head(10001L) |>
        dplyr::pull("observation_joinid")
      if (length(ids) <= 10000L) {
        observation_ids <- as.character(ids)
      }
    }
    source <- source_metadata_table(atlas_id, con, cache_directory, observation_ids)
    matched_keys <- source |>
      dplyr::select(dplyr::all_of(keys)) |>
      dplyr::semi_join(input, by = keys, na_matches = "never")
    duplicates <- matched_keys |>
      dplyr::group_by(dplyr::across(dplyr::all_of(keys))) |>
      dplyr::summarise(matches = dplyr::n(), .groups = "drop") |>
      dplyr::filter(.data$matches > 1L) |>
      utils::head(1L) |>
      dplyr::collect()
    if (nrow(duplicates)) {
      cli::cli_abort("Source metadata for atlas {.val {atlas_id}} contains duplicate cell keys.")
    }

    dplyr::left_join(input, source, by = keys, suffix = c("", "_source"),
      na_matches = "never"
    )
  })

  result <- source_metadata_union(tables)
  dplyr::group_by(result, dplyr::across(dplyr::all_of(grouping)))
}
