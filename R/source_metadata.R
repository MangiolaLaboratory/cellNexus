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

# Use the same release mapping for R and for the SQL join.
source_census_pattern <- "^(hca|cellxgene|census)_([0-9]{4})(/.*)?$"
source_census_replacement <- "census_\\2"

source_metadata_files <- function(atlas, cache_directory) {
  checkmate::assert_character(atlas, any.missing = FALSE, min.len = 1L)
  aliases <- unname(source_atlas_ids[atlas])
  atlas_ids <- unique(dplyr::coalesce(aliases, atlas))
  source_ids <- sub(source_census_pattern, source_census_replacement, atlas_ids)
  census_versions <- unname(source_census_versions[source_ids])
  census <- !is.na(census_versions)

  filenames <- unname(source_parquet_files[atlas_ids])
  filenames[census] <- paste0("census_obs_", census_versions[census], ".parquet")
  unknown <- atlas_ids[is.na(filenames)]
  if (length(unknown)) {
    cli::cli_abort("No source metadata is registered for atlas {.val {unknown}}.")
  }
  data.frame(
    atlas_id = atlas_ids, source_id = source_ids, census_version = census_versions,
    path = file.path(cache_directory, filenames)
  )
}

prepare_source_metadata <- function(files) {
  for (i in which(!file.exists(files$path))) {
    path <- files$path[[i]]
    version <- files$census_version[[i]]
    if (is.na(version)) {
      sync_remote_files(get_metadata_url(basename(path)), path, progress = TRUE)
    } else {
      get_census_metadata(version, parquet_path = path)
    }
  }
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

source_metadata_tables <- function(files, con) {
  Map(function(atlas_id, version, path) {
    source <- duckdb_read_parquet(con, path)
    if (!is.na(version)) {
      return(source |>
        dplyr::mutate(
          atlas_id = !!atlas_id,
          observation_joinid = as.character(.data$observation_joinid)
        ))
    }

    source <- source |> dplyr::filter(.data$atlas_id == !!atlas_id)
    if ("nfeature_expressed_thresh" %in% colnames(source) &&
        !"nfeature_expressed_threshold" %in% colnames(source)) {
      source <- dplyr::rename(source, nfeature_expressed_threshold = "nfeature_expressed_thresh")
    }
    source
  }, files$atlas_id, files$census_version, files$path)
}

source_join_columns <- list(
  census = c("dataset_id", "observation_joinid"),
  parquet = c("file_id_cellNexus_single_cell", "cell_id")
)

# Give both key types a common SQL representation. The Parquet cell IDs are
# integers stored as either integer or double depending on the atlas.
source_join_expressions <- list(
  census = c('CAST("dataset_id" AS VARCHAR)', 'CAST("observation_joinid" AS VARCHAR)'),
  parquet = c('CAST("file_id_cellNexus_single_cell" AS VARCHAR)',
    'CAST(CAST("cell_id" AS BIGINT) AS VARCHAR)')
)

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
  files <- source_metadata_files(atlas, cache_directory)
  prepare_source_metadata(files)
  if (is.null(connection)) {
    connection <- DBI::dbConnect(duckdb::duckdb(), read_only = TRUE)
  }
  source_metadata_union(source_metadata_tables(files, connection))
}

#' Join cached source annotations to a cellNexus query
#'
#' Builds a lazy DuckDB left join with one reference to the input query.
#' Prepare the source files once with [get_source_metadata()] using the same
#' atlas selection and cache directory.
#'
#' Census uses `dataset_id` and `observation_joinid`, scoped to the pinned
#' Census release. Parquet-backed atlases use `file_id_cellNexus_single_cell`
#' and `cell_id`, scoped to the full `atlas_id`. Keep `atlas_id` and the keys
#' for the selected source types in the input query.
#'
#' @param metadata Lazy DuckDB query returned by [get_metadata()].
#' @param cache_directory Directory containing the prepared source Parquet files.
#' @param atlas Atlas names or versioned `atlas_id` values, as in
#'   [get_source_metadata()]. Defaults to the current releases of all five
#'   atlases. Input rows outside the selected sources are kept with missing
#'   source annotations.
#' @return A lazy DuckDB table. When a source annotation shares an input column
#'   name, the source column gets the suffix `_source`.
#' @export
#' @examples
#' \dontrun{
#' get_source_metadata("census_2024")
#' metadata <- get_metadata() |>
#'   join_source_metadata(atlas = "census_2024")
#' }
join_source_metadata <- function(metadata, cache_directory = get_default_cache_dir(),
                                 atlas = names(source_atlas_ids)) {
  if (!inherits(metadata, "tbl_sql") ||
      !inherits(dbplyr::remote_con(metadata), "duckdb_connection")) {
    cli::cli_abort("{.arg metadata} must be a lazy DuckDB query from {.fun get_metadata}.")
  }

  files <- source_metadata_files(atlas, cache_directory)
  # Historical cellNexus versions can share the same pinned Census snapshot.
  files <- files[!duplicated(files$source_id), , drop = FALSE]
  missing_files <- basename(files$path[!file.exists(files$path)])
  if (length(missing_files)) {
    cli::cli_abort(c(
      "Source metadata files are missing from the cache: {.val {missing_files}}.",
      "i" = "Run {.fun get_source_metadata} with the same {.arg atlas} and {.arg cache_directory} first."
    ))
  }

  kinds <- rep("census", nrow(files))
  kinds[is.na(files$census_version)] <- "parquet"
  selected_kinds <- unique(kinds)
  required <- c("atlas_id", unlist(source_join_columns[selected_kinds], use.names = FALSE))
  missing_columns <- setdiff(required, colnames(metadata))
  if (length(missing_columns)) {
    cli::cli_abort("{.arg metadata} must include {.field {missing_columns}} for the selected sources.")
  }

  con <- dbplyr::remote_con(metadata)
  tables <- source_metadata_tables(files, con)
  # Keep the SQL join keys distinct from all input and source columns.
  key_names <- utils::tail(make.unique(c(
    colnames(metadata), unlist(lapply(tables, colnames), use.names = FALSE),
    ".source_atlas", ".source_group", ".source_cell"
  )), 3L)

  sources <- Map(function(table, source_id, kind) {
    keys <- source_join_expressions[[kind]]
    table |>
      dplyr::mutate(
        !!key_names[1L] := !!source_id,
        !!key_names[2L] := dbplyr::sql(keys[1L]),
        !!key_names[3L] := dbplyr::sql(keys[2L])
      ) |>
      dplyr::select(-dplyr::all_of(c("atlas_id", source_join_columns[[kind]])))
  }, tables, files$source_id, kinds)
  sources <- source_metadata_union(sources)

  route <- paste0(
    'regexp_replace("atlas_id", ', DBI::dbQuoteString(con, source_census_pattern),
    ", ", DBI::dbQuoteString(con, source_census_replacement), ")"
  )
  input_keys <- source_join_expressions[[selected_kinds[1L]]]
  if (length(selected_kinds) > 1L) {
    input_keys <- paste0(
      "CASE WHEN starts_with(", route, ", 'census_') THEN ",
      source_join_expressions$census, " ELSE ", source_join_expressions$parquet, " END"
    )
  }

  metadata |>
    dplyr::mutate(
      !!key_names[1L] := dbplyr::sql(route),
      !!key_names[2L] := dbplyr::sql(input_keys[1L]),
      !!key_names[3L] := dbplyr::sql(input_keys[2L])
    ) |>
    dplyr::left_join(sources, by = key_names, suffix = c("", "_source"), na_matches = "never") |>
    dplyr::select(-dplyr::all_of(key_names))
}
