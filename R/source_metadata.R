# Source-atlas metadata that sits beside the harmonised cellNexus table.

#' Harmonised columns retained by [get_metadata()] for HTA releases.
#' @keywords internal
#' @noRd
hta_core_metadata_columns <- c(
  "cell_id",
  "observation_joinid",
  "dataset_id",
  "sample_id",
  "donor_id",
  "feature_count",
  "age_days",
  "nFeature_expressed_in_sample",
  "nCount_RNA",
  "empty_droplet",
  "cell_type_unified_ensemble",
  "is_immune",
  "subsets_Mito_percent",
  "subsets_Ribo_percent",
  "high_mitochondrion",
  "high_ribosome",
  "scDblFinder.class",
  "file_id_cellNexus_single_cell",
  "file_id_cellNexus_pseudobulk",
  "count_upper_bound",
  "nfeature_expressed_thresh",
  "inferred_distribution",
  "inversed_inferred_distribution",
  "alive",
  "cell_annotation_blueprint_singler",
  "cell_annotation_monaco_singler",
  "cell_annotation_azimuth_l2",
  "ethnicity_flagging_score",
  "low_confidence_ethnicity",
  ".aggregated_cells",
  "imputed_ethnicity",
  "max_lt_10,min_lt_0,rounding_error",
  "atlas_id"
)

#' Alternate HTA parquet names mapped onto the harmonised core list.
#' @keywords internal
#' @noRd
hta_core_metadata_aliases <- c(
  nfeature_expressed_threshold = "nfeature_expressed_thresh"
)

#' Public HTAN portal ClickHouse endpoint used by the explore page.
#' These read-only credentials are embedded in the portal JavaScript bundle.
#' @keywords internal
#' @noRd
hta_clickhouse_url <- "https://dl96orhu96.us-east-1.aws.clickhouse.cloud:8443/"
hta_clickhouse_db <- "htan_2026_951"
hta_clickhouse_user <- "htanwebuser"
hta_clickhouse_password <- "HT4N_P0RT4L_isDaBest"

#' Phase 1 explore filters used to build the HTA scRNA-seq atlas.
#' Assay scRNA-seq, Level 3 or 4, Synapse data access.
#' @keywords internal
#' @noRd
hta_portal_file_filter <- paste(
  "assayName = 'scRNA-seq'",
  "AND level IN ('Level 3', 'Level 4')",
  "AND downloadSource = 'Synapse'"
)

#' TRUE when every metadata parquet path is an HTA release file.
#' @keywords internal
#' @noRd
is_hta_metadata_path <- function(path) {
  grepl("hta", basename(path), ignore.case = TRUE)
}

#' Keep only harmonised HTA columns, mapping known parquet aliases first.
#' @keywords internal
#' @noRd
restrict_hta_metadata_columns <- function(table, parquet_paths) {
  if (length(parquet_paths) == 0L || !all(is_hta_metadata_path(parquet_paths))) {
    return(table)
  }

  cols <- colnames(table)
  rename_map <- hta_core_metadata_aliases[
    names(hta_core_metadata_aliases) %in% cols &
      !unname(hta_core_metadata_aliases) %in% cols
  ]
  if (length(rename_map) > 0L) {
    announce_map <- names(rename_map)
    names(announce_map) <- unname(rename_map)
    announce_hta_column_renames(announce_map)
    rename_from <- names(rename_map)
    names(rename_from) <- unname(rename_map)
    table <- dplyr::rename(table, dplyr::all_of(rename_from))
  }

  keep <- intersect(hta_core_metadata_columns, colnames(table))
  dplyr::select(table, dplyr::all_of(keep))
}

#' Build the ClickHouse HTTP URL used to download one HTAN table.
#' @keywords internal
#' @noRd
hta_clickhouse_query_url <- function(sql) {
  httr::modify_url(
    hta_clickhouse_url,
    query = list(
      database = hta_clickhouse_db,
      query = paste(sql, "FORMAT TSVWithNames")
    )
  )
}

#' Download a ClickHouse query as a TSV data frame.
#' @keywords internal
#' @noRd
download_hta_clickhouse_table <- function(sql, dest_file) {
  dir.create(dirname(dest_file), recursive = TRUE, showWarnings = FALSE)
  response <- httr::GET(
    hta_clickhouse_url,
    httr::authenticate(
      hta_clickhouse_user,
      hta_clickhouse_password,
      type = "basic"
    ),
    query = list(
      database = hta_clickhouse_db,
      query = paste(sql, "FORMAT TSVWithNames")
    )
  )
  httr::stop_for_status(response)
  writeBin(httr::content(response, as = "raw"), dest_file)
  dest_file
}

#' Convert ClickHouse array text to a comma-separated string.
#' @keywords internal
#' @noRd
flatten_hta_clickhouse_array <- function(x) {
  x <- as.character(x)
  is_array <- !is.na(x) & grepl("^\\[.*\\]$", x)
  x[is_array] <- gsub("^\\[|\\]$", "", x[is_array])
  x[is_array] <- gsub("'", "", x[is_array], fixed = TRUE)
  x[is_array] <- gsub("\\s*,\\s*", ", ", x[is_array])
  x
}

#' Read a downloaded HTAN TSV and flatten ClickHouse array columns.
#' @keywords internal
#' @noRd
read_hta_portal_tsv <- function(path) {
  df <- utils::read.delim(
    path,
    sep = "\t",
    quote = "",
    na.strings = c("NA", "", "\\N"),
    header = TRUE,
    check.names = FALSE,
    stringsAsFactors = FALSE
  )
  df[] <- lapply(df, flatten_hta_clickhouse_array)
  names(df) <- make.names(names(df), unique = TRUE)
  tibble::as_tibble(df)
}

#' Report source-atlas column renames when joining to harmonised metadata.
#' @keywords internal
#' @noRd
announce_source_metadata_renames <- function(source_name, source_cols) {
  if (grepl("hta", source_name, ignore.case = TRUE)) {
    present <- hta_source_rename_map[names(hta_source_rename_map) %in% source_cols]
    announce_hta_column_renames(present)
  }
  is_tme <- grepl("tme", source_name, ignore.case = TRUE) ||
    "original_cell_id" %in% source_cols
  if (is_tme) {
    present <- tme_source_rename_map[names(tme_source_rename_map) %in% source_cols]
    announce_hta_column_renames(present)
  }
  invisible(NULL)
}

#' Tell the user that a source column was renamed.
#' `rename_map` uses dplyr names: new_name = old_name.
#' @keywords internal
#' @noRd
announce_hta_column_renames <- function(rename_map) {
  if (length(rename_map) == 0L) {
    return(invisible(NULL))
  }
  for (new_name in names(rename_map)) {
    old_name <- unname(rename_map[[new_name]])
    if (is.na(old_name) || !nzchar(old_name) || identical(old_name, new_name)) {
      next
    }
    cli::cli_alert_warning(
      "cellNexus says: {old_name} is renamed to {new_name}"
    )
  }
  invisible(NULL)
}

#' Harmonised renames applied to the original HTAN ClickHouse columns.
#' Names are cellNexus names; values are the ClickHouse source names.
#' @keywords internal
#' @noRd
hta_source_rename_map <- c(
  donor_id = "ParticipantID",
  diagnosis_age = "AgeatDiagnosis",
  center = "atlas_name",
  center_id = "atlasid",
  sex = "Gender",
  tissue = "TissueorOrganofOrigin",
  url = "ProtocolLink",
  primary_diagnosis = "PrimaryDiagnosis",
  assay = "assayName"
)

#' Expand comma-separated biospecimen IDs to one row per biospecimen.
#' @keywords internal
#' @noRd
expand_hta_biospecimen_rows <- function(df, column = "Biospecimen") {
  values <- strsplit(as.character(df[[column]]), ",\\s*")
  values <- lapply(values, function(ids) {
    ids <- ids[nzchar(ids)]
    if (length(ids) == 0L) NA_character_ else ids
  })
  idx <- rep(seq_len(nrow(df)), lengths(values))
  out <- df[idx, , drop = FALSE]
  out[[column]] <- unlist(values, use.names = FALSE)
  tibble::as_tibble(out)
}

#' Derive cellNexus sample_id values from HTAN file metadata.
#' Matches the HTA atlas construction rules for HTAPP channels and CHOP runs.
#' @keywords internal
#' @noRd
derive_hta_sample_ids <- function(file_metadata) {
  file_metadata <- file_metadata |>
    dplyr::filter(
      .data$Filename != "single_cell_RNAseq_level_4_lung/lung_HTA1_203_332102_ch1_L4.tsv"
    ) |>
    dplyr::mutate(
      Filename_basename = basename(.data$Filename),
      run_dir = basename(dirname(.data$Filename)),
      filename_renamed = stringr::str_replace_all(
        .data$Filename_basename, "ch(?=[0-9]+)", "channel"
      ),
      channel_number = stringr::str_extract(.data$filename_renamed, "channel[0-9]+"),
      library_id = stringr::str_extract(
        .data$filename_renamed, "[^_]+(?=_channel[0-9]+)"
      ),
      library_channel = dplyr::if_else(
        !is.na(.data$library_id) & !is.na(.data$channel_number),
        stringr::str_c(.data$library_id, "_", .data$channel_number),
        NA_character_
      )
    ) |>
    expand_hta_biospecimen_rows("Biospecimen")

  chop_l3_multirun_bios <- file_metadata |>
    dplyr::filter(
      .data$Atlas.Name == "HTAN CHOP",
      .data$Level == "Level 3",
      !grepl(",", .data$Biospecimen),
      .data$Biospecimen != "0 Biospecimens",
      !stringr::str_detect(.data$Filename, "_bak/"),
      !stringr::str_detect(.data$Filename, "snRNA"),
      .data$Filename_basename %in% c(
        "barcodes.tsv.gz", "features.tsv.gz", "matrix.mtx.gz"
      )
    ) |>
    dplyr::group_by(.data$Biospecimen) |>
    dplyr::summarise(n_runs = dplyr::n_distinct(.data$run_dir), .groups = "drop") |>
    dplyr::filter(.data$n_runs > 1L) |>
    dplyr::pull(.data$Biospecimen)

  file_metadata |>
    dplyr::group_by(.data$Atlas.Name, .data$Biospecimen) |>
    dplyr::mutate(
      n_files_per_biospecimen = dplyr::n(),
      sample_id = dplyr::case_when(
        .data$Atlas.Name == "HTAN HTAPP" & .data$n_files_per_biospecimen > 4 ~
          paste(.data$Biospecimen, .data$library_channel, sep = "___"),
        .data$Atlas.Name == "HTAN CHOP" & .data$Level == "Level 3" &
          .data$Biospecimen %in% chop_l3_multirun_bios ~
          paste(.data$Biospecimen, .data$run_dir, sep = "___"),
        TRUE ~ .data$Biospecimen
      )
    ) |>
    dplyr::ungroup() |>
    dplyr::distinct(
      .data$sample_id, .data$Biospecimen, .data$Assay, .data$Organ,
      .data$Atlas.Name, .data$Atlasid
    ) |>
    dplyr::mutate(
      file_id_cellNexus_single_cell = paste0(.data$sample_id, ".h5ad"),
      file_id_cellNexus_pseudobulk = .data$file_id_cellNexus_single_cell
    )
}

#' Map ClickHouse HTAN file columns onto the atlas-build join names.
#' @keywords internal
#' @noRd
standardise_hta_file_metadata <- function(file_metadata) {
  tibble::tibble(
    Filename = file_metadata$Filename,
    Biospecimen = file_metadata$biospecimenIds,
    Assay = file_metadata$assayName,
    Level = file_metadata$level,
    Organ = file_metadata$TissueorOrganofOrigin,
    Atlas.Name = file_metadata$atlas_name,
    Atlasid = file_metadata$atlasid
  )
}

#' @keywords internal
#' @noRd
standardise_hta_sample_metadata <- function(sample_metadata) {
  sample_metadata |>
    dplyr::mutate(
      HTAN.Biospecimen.ID = .data$HTANBiospecimenID,
      Atlas.Name = .data$atlas_name,
      Participant.ID = .data$ParticipantID,
      Protocol.Link = .data$ProtocolLink,
      Atlas.ID = .data$atlasid,
      Level = .data$level
    )
}

#' @keywords internal
#' @noRd
standardise_hta_donor_metadata <- function(donor_metadata) {
  donor_metadata |>
    dplyr::mutate(
      HTAN.Participant.ID = .data$HTANParticipantID,
      Atlas.Name = .data$atlas_name,
      Atlas.ID = .data$atlasid,
      Level = .data$level,
      Age.at.Diagnosis..years. = suppressWarnings(as.numeric(.data$AgeatDiagnosis)) / 365,
      Gender = .data$Gender,
      Primary.Diagnosis = .data$PrimaryDiagnosis,
      Race = .data$Race,
      Ethnicity = .data$Ethnicity
    )
}

#' Join HTAN file, biospecimen, and donor tables and rename harmonised columns.
#' @keywords internal
#' @noRd
package_hta_metadata <- function(file_metadata, sample_metadata, donor_metadata) {
  file_metadata <- standardise_hta_file_metadata(file_metadata)
  sample_metadata <- standardise_hta_sample_metadata(sample_metadata) |>
    dplyr::select(dplyr::where(~ !all(is.na(.))))
  donor_metadata <- standardise_hta_donor_metadata(donor_metadata) |>
    dplyr::select(dplyr::where(~ !all(is.na(.))))

  sample_ids <- derive_hta_sample_ids(file_metadata)

  packaged <- sample_ids |>
    dplyr::filter(stringr::str_detect(.data$Biospecimen, "HTA")) |>
    dplyr::left_join(
      sample_metadata,
      by = c("Biospecimen" = "HTAN.Biospecimen.ID", "Atlas.Name"),
      suffix = c("", ".sample")
    ) |>
    dplyr::left_join(
      donor_metadata,
      by = c(
        "Participant.ID" = "HTAN.Participant.ID",
        "Atlas.Name",
        "Atlas.ID",
        "Level"
      ),
      suffix = c("", ".donor")
    )

  rename_map <- c(
    donor_id = "Participant.ID",
    diagnosis_age = "Age.at.Diagnosis..years.",
    center = "Atlas.Name",
    center_id = "Atlas.ID",
    sex = "Gender",
    tissue = "Organ",
    url = "Protocol.Link",
    primary_diagnosis = "Primary.Diagnosis",
    assay = "Assay"
  )
  rename_map <- rename_map[rename_map %in% names(packaged)]
  packaged <- dplyr::rename(packaged, dplyr::all_of(rename_map))

  packaged |>
    dplyr::mutate(
      self_reported_ethnicity = dplyr::if_else(
        !is.na(.data$Race) & !is.na(.data$Ethnicity),
        paste(.data$Race, .data$Ethnicity, sep = "___"),
        "unknown"
      ),
      sex = tolower(.data$sex),
      age_days = .data$diagnosis_age * 365,
      tissue = tolower(.data$tissue),
      sex = dplyr::if_else(is.na(.data$sex), "unknown", .data$sex),
      assay = dplyr::if_else(is.na(.data$assay), "scRNA-seq", .data$assay)
    ) |>
    dplyr::select(-dplyr::any_of(c(
      "Synapse.ID.x", "Synapse.ID.y", "synapseId", "synapseId.sample",
      "synapseId.donor", "AtlasMeta", "AtlasMeta.sample", "AtlasMeta.donor"
    ))) |>
    dplyr::filter(!is.na(.data$sample_id), .data$sample_id != "NA") |>
    dplyr::group_by(.data$sample_id) |>
    dplyr::slice_min(nchar(.data$tissue), n = 1, with_ties = FALSE) |>
    dplyr::ungroup() |>
    dedupe_hta_column_names()
}

#' Drop later columns whose names collide case-insensitively.
#' DuckDB treats column names as case-insensitive.
#' @keywords internal
#' @noRd
dedupe_hta_column_names <- function(df) {
  keep <- !duplicated(tolower(names(df)))
  df[, keep, drop = FALSE]
}

#' Download the three filtered HTAN portal tables.
#' @keywords internal
#' @noRd
download_hta_portal_metadata <- function(cache_directory, overwrite = FALSE) {
  source_dir <- file.path(cache_directory, "hta_source")
  dir.create(source_dir, recursive = TRUE, showWarnings = FALSE)

  files_path <- file.path(source_dir, "files_metadata_scRNAseq_synapse_level3_4.tsv")
  samples_path <- file.path(source_dir, "samples_metadata_scRNAseq_synapse_level3_4.tsv")
  donors_path <- file.path(source_dir, "donors_metadata_scRNAseq_synapse_level3_4.tsv")

  file_sql <- paste("SELECT * FROM files WHERE", hta_portal_file_filter)
  sample_sql <- paste(
    "SELECT * FROM specimen WHERE BiospecimenID IN (",
    "SELECT biospecimenIds FROM files ARRAY JOIN biospecimenIds WHERE",
    hta_portal_file_filter, ")"
  )
  donor_sql <- paste(
    "SELECT * FROM cases WHERE ParticipantID IN (",
    "SELECT demographicsIds FROM files ARRAY JOIN demographicsIds WHERE",
    hta_portal_file_filter,
    "UNION DISTINCT",
    "SELECT diagnosisIds FROM files ARRAY JOIN diagnosisIds WHERE",
    hta_portal_file_filter, ")"
  )

  downloads <- list(
    files = list(sql = file_sql, path = files_path),
    samples = list(sql = sample_sql, path = samples_path),
    donors = list(sql = donor_sql, path = donors_path)
  )

  for (item in downloads) {
    if (overwrite || !file.exists(item$path)) {
      source_url <- hta_clickhouse_query_url(item$sql)
      cli::cli_alert_info("Downloading {source_url} to {.path {item$path}}")
      download_hta_clickhouse_table(item$sql, item$path)
    }
  }

  list(files = files_path, samples = samples_path, donors = donors_path)
}

#' Download, package, and harmonise original HTA annotations
#'
#' Downloads the HTAN Phase 1 explore tables for biospecimens, cases, and files
#' using the same filters as the atlas build: scRNA-seq, Level 3 or Level 4, and
#' Synapse data access. The portal download button writes these tables in the
#' browser, so this function queries the same public HTAN ClickHouse endpoint
#' and caches the TSV files locally.
#'
#' File, sample, and donor tables are joined with the cellNexus HTA sample
#' identifiers, then columns are renamed to the harmonised cellNexus names.
#' Original HTAN annotations are retained. `sample_id` and `donor_id` are kept
#' so the result can be joined to [get_metadata()].
#'
#' @param cache_directory Directory used to cache the downloaded TSV files and
#'   the packaged parquet table.
#' @param use_cache If `TRUE`, reuse a previously packaged parquet file.
#' @return A tibble with one row per HTA `sample_id`.
#' @keywords internal
#' @noRd
get_hta_metadata <- function(cache_directory = get_default_cache_dir(),
                             use_cache = TRUE) {
  packaged_path <- file.path(cache_directory, "hta_source", "hta_source_metadata.parquet")
  if (isTRUE(use_cache) && file.exists(packaged_path) &&
      requireNamespace("arrow", quietly = TRUE)) {
    return(arrow::read_parquet(packaged_path))
  }

  paths <- download_hta_portal_metadata(cache_directory, overwrite = !use_cache)
  packaged <- package_hta_metadata(
    read_hta_portal_tsv(paths$files),
    read_hta_portal_tsv(paths$samples),
    read_hta_portal_tsv(paths$donors)
  )

  if (requireNamespace("arrow", quietly = TRUE)) {
    dir.create(dirname(packaged_path), recursive = TRUE, showWarnings = FALSE)
    arrow::write_parquet(packaged, packaged_path)
  }

  packaged
}

#' Zenodo DOI for the human tumour microenvironment atlas.
#' @keywords internal
#' @noRd
tme_zenodo_doi <- "10.5281/zenodo.23029384"

#' Direct download URL for the human TME metadata table.
#' @keywords internal
#' @noRd
tme_metadata_url <- paste0(
  "https://zenodo.org/records/23029384/files/",
  "tme_atlas_human_metadata.csv.gz?download=1"
)

#' Harmonised renames applied to the original TME metadata columns.
#' Names are cellNexus names; values are the source CSV names.
#' @keywords internal
#' @noRd
tme_source_rename_map <- c(
  original_cell_id = "barcode",
  sample_id = "sample",
  dataset_id = "study",
  tissue = "organ",
  cell_type = "cellType_fine"
)

#' Download the human TME metadata CSV from Zenodo.
#' @keywords internal
#' @noRd
download_tme_source_metadata <- function(cache_directory, overwrite = FALSE) {
  dest_file <- file.path(
    cache_directory, "tme_source", "tme_atlas_human_metadata.csv.gz"
  )
  dir.create(dirname(dest_file), recursive = TRUE, showWarnings = FALSE)
  if (isTRUE(overwrite) || !file.exists(dest_file)) {
    cli::cli_alert_info(
      "Zenodo is hosted at CERN in Switzerland, so this download may be slow."
    )
  }
  sync_remote_file(tme_metadata_url, dest_file, overwrite = overwrite)
  dest_file
}

#' Read, rename, and add cellNexus join keys to the TME metadata CSV.
#' @keywords internal
#' @noRd
package_tme_metadata <- function(csv_path) {
  con <- DBI::dbConnect(duckdb::duckdb(), dbdir = ":memory:")
  on.exit(DBI::dbDisconnect(con, shutdown = TRUE), add = TRUE)

  sql <- sprintf(
    paste(
      "SELECT",
      "barcode AS original_cell_id,",
      "sample AS sample_id,",
      "study AS dataset_id,",
      "organ AS tissue,",
      "cancer, site, nCount_RNA, nFeature_RNA, \"percent.mt\",",
      "cellType_fine, cellType_fine_abbr, sorting, clinical_stage,",
      "treatment_response,",
      "CASE WHEN cellType_fine IS NULL OR cellType_fine = ''",
      "THEN 'Unknown' ELSE cellType_fine END AS cell_type,",
      "CAST(TRUE AS BOOLEAN) AS is_primary_data,",
      "CAST(row_number() OVER (PARTITION BY sample ORDER BY barcode)",
      "AS INTEGER) AS cell_id",
      "FROM read_csv_auto(%s, nullstr = ['NA', ''], header = true,",
      "types = {'clinical_stage': 'VARCHAR'})"
    ),
    as.character(DBI::dbQuoteString(con, csv_path))
  )

  dplyr::tbl(con, dbplyr::sql(sql)) |>
    dplyr::collect() |>
    tibble::as_tibble()
}

#' Download, package, and harmonise original human TME annotations
#'
#' Downloads `tme_atlas_human_metadata.csv.gz` from Zenodo DOI
#' `10.5281/zenodo.23029384` and caches the file locally. Zenodo is hosted at
#' CERN in Switzerland, so the first download may be slow. Source columns are
#' renamed to the cellNexus names used when the scTME atlas was built:
#' `barcode` to `original_cell_id`, `sample` to `sample_id`, `study` to
#' `dataset_id`, `organ` to `tissue`, and `cellType_fine` to `cell_type`.
#' Missing `cell_type` labels are set to `Unknown`. `cell_id` is the per-sample rank of
#' `original_cell_id`, matching the scTME parquet. Original TME annotations
#' are retained. `sample_id` and `cell_id` are kept so the result can be
#' joined to [get_metadata()].
#'
#' @param cache_directory Directory used to cache the downloaded CSV and the
#'   packaged parquet table.
#' @param use_cache If `TRUE`, reuse a previously packaged parquet file.
#' @return A tibble with one row per TME cell.
#' @keywords internal
#' @noRd
get_tme_metadata <- function(cache_directory = get_default_cache_dir(),
                             use_cache = TRUE) {
  packaged_path <- file.path(
    cache_directory, "tme_source", "tme_source_metadata.parquet"
  )
  if (isTRUE(use_cache) && file.exists(packaged_path) &&
      requireNamespace("arrow", quietly = TRUE)) {
    return(arrow::read_parquet(packaged_path))
  }

  csv_path <- download_tme_source_metadata(
    cache_directory, overwrite = !use_cache
  )
  packaged <- package_tme_metadata(csv_path)

  if (requireNamespace("arrow", quietly = TRUE)) {
    dir.create(dirname(packaged_path), recursive = TRUE, showWarnings = FALSE)
    arrow::write_parquet(packaged, packaged_path)
  }

  packaged
}

#' Column names of a source metadata table, including Arrow Tables.
#' @keywords internal
#' @noRd
source_metadata_colnames <- function(tbl) {
  if (inherits(tbl, c("ArrowTabular", "Table", "RecordBatch"))) {
    return(names(tbl))
  }
  colnames(tbl)
}

#' Hardcoded join keys for each source atlas.
#' @keywords internal
#' @noRd
source_metadata_join_key_map <- list(
  hca_2024 = c("dataset_id", "observation_joinid"),
  hca_2025 = c("dataset_id", "observation_joinid"),
  hta_2026 = "sample_id",
  scTME_2026 = c("sample_id", "cell_id"),
  prostate_2026 = character(0)
)

#' Return the hardcoded join keys for a named source atlas.
#' @keywords internal
#' @noRd
source_metadata_join_keys <- function(source_name) {
  if (!source_name %in% names(source_metadata_join_key_map)) {
    cli::cli_abort(c(
      "Cannot join source metadata {.val {source_name}}.",
      "i" = "Use a source name in {.val {names(source_metadata_join_key_map)}}."
    ))
  }
  source_metadata_join_key_map[[source_name]]
}

#' Join source-atlas annotations onto a cellNexus metadata query
#'
#' Left-joins one or more source metadata tables to the harmonised
#' [get_metadata()] result. Join keys are hardcoded by source name:
#' `hca_2024` and `hca_2025` use `dataset_id` and `observation_joinid`,
#' `hta_2026` uses `sample_id`, and `scTME_2026` uses `sample_id` and
#' `cell_id`. `prostate_2026` is returned unchanged. Harmonised column
#' renames are reported here, for example `organ is renamed to tissue`.
#'
#' @param metadata A metadata table returned by [get_metadata()].
#' @param get_source_metadata A named list of source metadata tables. Names
#'   must be source atlas names such as `"hca_2024"`, `"hta_2026"`, or
#'   `"scTME_2026"`. Each table must contain the join keys for that source.
#' @return The input metadata with source annotations attached. Overlapping
#'   non-key columns from the source tables are suffixed with `_source`.
#'   For `prostate_2026`, the input metadata is returned unchanged.
#' @keywords internal
#' @noRd
join_source_metadata <- function(metadata, get_source_metadata) {
  if (!is.list(get_source_metadata) || is.null(names(get_source_metadata)) ||
      any(!nzchar(names(get_source_metadata)))) {
    cli::cli_abort("{.arg get_source_metadata} must be a named list of source metadata tables.")
  }

  joined <- metadata

  for (source_name in names(get_source_metadata)) {
    join_keys <- source_metadata_join_keys(source_name)
    if (length(join_keys) == 0L) {
      next
    }

    source_tbl <- get_source_metadata[[source_name]]
    if (inherits(source_tbl, "tbl_sql")) {
      source_tbl <- dplyr::collect(source_tbl)
    }

    joined_cols <- colnames(joined)
    source_cols <- source_metadata_colnames(source_tbl)

    if (!all(join_keys %in% joined_cols) || !all(join_keys %in% source_cols)) {
      cli::cli_abort(c(
        "Cannot join source metadata {.val {source_name}}.",
        "i" = "Keep {.field {join_keys}} in both tables."
      ))
    }

    announce_source_metadata_renames(source_name, source_cols)

    source_tbl <- tibble::as_tibble(source_tbl)
    joined <- dplyr::left_join(
      joined,
      source_tbl,
      by = join_keys,
      suffix = c("", "_source"),
      copy = TRUE
    )
  }

  joined
}
