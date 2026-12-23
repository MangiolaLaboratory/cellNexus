# Functions that relate to the harmonised metadata database

#' Environment that we use to cache the DuckDB connections
#' @keywords internal
#' @noRd
cache <- rlang::env(
  metadata_table = rlang::env()
)

#' Dictionary mapping user-facing atlas aliases to their parquet filenames.
#' Internal callers that already supply a full filename are passed through
#' unchanged (the alias lookup returns NA for unknown keys, which triggers
#' the identity fallback).
#' @keywords internal
#' @noRd
metadata_aliases <- c(
  hca_2024 = "hca2024_v2.4.0.parquet",
  hca_2025 = "hca2025_v0.2.0.parquet",
  hta_2026 = "hta_2026.v0.3.0.parquet",
  scTME_2026 = "scTME_metadata.v0.2.0.parquet",
  prostate_2026 = "prostate_metadata.v0.3.4.parquet"
)

#' Returns the URLs for all metadata files
#'
#' @param databases A character vector of atlas aliases or raw parquet
#'   filenames. Recognised aliases are `"hca_2024"`, `"hca_2025"`,
#'   `"hta_2026"`, `"scTME_2026"`, and `"prostate_2026"`.
#'   Raw filenames (e.g. `"atlas_versions.parquet"` or
#'   `"prostate_metadata.v0.3.4.parquet"`) are passed through unchanged.
#' @export
#' @return A character vector of URLs to parquet files
#' @examples
#' get_metadata_url("hca_2024")
#' @references Shen, M., Y. Gao, N. Liu, D. Bhuva, M. Milton, J. Henao,
#'   J. Andrews, E. Yang, C. Zhan, N. Liu, S. Si, J. W. Hutchison,
#'   M. H. Shakeel, M. Morgan, A. T. Papenfuss, J. Iskander, J. M. Polo,
#'   and S. Mangiola. "cellNexus: Quality control, annotation, aggregation
#'   and analytical layers for the Human Cell Atlas data." bioRxiv (2026).
#'   doi:10.64898/2026.04.14.718336.
#' @source [Shen et al.,2026](https://www.biorxiv.org/content/10.64898/2026.04.14.718336v3)
get_metadata_url <- function(databases = c("hca_2024")) {
  dbs <- ifelse(
    databases %in% names(metadata_aliases),
    metadata_aliases[databases],
    databases
  )
  glue::glue(
    "https://object-store.rc.nectar.org.au/v1/AUTH_06d6e008e3e642da99d806ba3ea629c5/cellNexus-metadata/{dbs}"
  )
}

#' URL pointing to the sample metadata file, which is smaller and for test,
#' demonstration, and vignette purposes only
#' @export
#' @return Character scalar consisting of the URL/URLs
#' @examples
#' get_metadata(cloud_metadata = SAMPLE_DATABASE_URL, cache_directory = tempdir())
#' @references Shen, M., Y. Gao, N. Liu, D. Bhuva, M. Milton, J. Henao,
#'   J. Andrews, E. Yang, C. Zhan, N. Liu, S. Si, J. W. Hutchison,
#'   M. H. Shakeel, M. Morgan, A. T. Papenfuss, J. Iskander, J. M. Polo,
#'   and S. Mangiola. "cellNexus: Quality control, annotation, aggregation
#'   and analytical layers for the Human Cell Atlas data." bioRxiv (2026).
#'   doi:10.64898/2026.04.14.718336.
#' @source [Shen et al.,2026](https://www.biorxiv.org/content/10.64898/2026.04.14.718336v3)
SAMPLE_DATABASE_URL <- c(
  paste0(
    "https://object-store.rc.nectar.org.au/v1/AUTH_06d6e008e3e642da99d806ba3ea629c5/",
    "cellNexus-metadata/sample_hca2024_v2.4.0.parquet"
  )
)

#' Gets the CellNexus metadata as a data frame.
#'
#' Downloads a parquet database of the Human Cell Atlas metadata to a local
#' cache, and then opens it as a data frame. It can then be filtered and passed
#' into [get_single_cell_experiment()] to obtain a
#' [`SingleCellExperiment::SingleCellExperiment-class`]
#'
#' @param cloud_metadata Optional character vector of any length. HTTP URL/URLs pointing
#'   to the name and location of parquet database/databases. By default, it points to
#'   cellNexus ARDC Nectar Research Cloud. Assign `NULL` to query local_metadata only
#'   if exists.
#' @param local_metadata Optional character vector of any length representing the local
#'   path of parquet database(s).
#' @param cache_directory Optional character vector of length 1. A file path on
#'   your local system to a directory (not a file) that will be used to store metadata.
#' @param use_cache Optional logical scalar. If `TRUE` (the default), and this
#'   function has been called before with the same parameters, then a cached
#'   reference to the table will be returned. If `FALSE`, a new connection will
#'   be created no matter what.
#' @return A lazy data.frame subclass containing the metadata. You can interact
#'   with this object using most standard dplyr functions. For string matching,
#'   it is recommended that you use `stringr::str_like` to filter character
#'   columns, as `stringr::str_match` will not work.
#' @export
#' @examples
#' library(dplyr)
#' # For fast build purpose only, you do not need to specify anything in cloud_metadata.
#' filtered_metadata <- get_metadata(cloud_metadata = SAMPLE_DATABASE_URL) |>
#'   filter(
#'     imputed_ethnicity == "African" &
#'       cell_type_unified_ensemble %LIKE% "%cd14%"
#'   )
#'
#' @importFrom DBI dbConnect
#' @importFrom duckdb duckdb
#' @importFrom dplyr tbl
#' @importFrom httr progress
#' @importFrom cli cli_alert_info hash_sha256
#' @importFrom glue glue glue_sql
#' @importFrom purrr walk
#' @importFrom dbplyr sql
#'
#' @details
#'
#' The metadata was collected from the Bioconductor package `cellxgenedp`.
#' `vignette("using_cellxgenedp", package="cellxgenedp")` provides an overview of the columns in the
#' metadata. The data for which the column `organism_name` included "Homo
#' sapiens" was collected collected from `cellxgenedp`.
#'
#' The columns `dataset_id` and `file_id_cellNexus_single_cell` link the datasets explorable through
#' `cellNexus` and `cellxgenedp`to the CELLxGENE portal.
#'
#' Our representation, harmonises the metadata at dataset, sample and cell
#' levels, in a unique coherent database table.
#'
#' Field definitions for the CELLxGENE schema follow the
#' [CELLxGENE schema 5.1.0](https://github.com/chanzuckerberg/single-cell-curation/blob/main/schema/5.1.0/schema.md).
#'
#' Through harmonisation and curation we introduced custom columns not present
#' in the original CELLxGENE metadata:
#'
#' `sample_id`: Sample identifier.
#' `age_days`: Donor age in days.
#' `empty_droplet`: Whether a cell is called an empty droplet from expressed-gene count per sample (default threshold 200; targeted panels may differ).
#' `alive`: Whether a cell passes viability / mitochondrial QC.
#' `scDblFinder.class`: Doublet, singlet, or unknown (`scDblFinder` default parameters).
#' `cell_type_unified_ensemble`: Consensus immune identity from Azimuth and SingleR (Blueprint, Monaco).
#' `cell_annotation_azimuth_l2`: Azimuth cell annotation.
#' `cell_annotation_blueprint_singler`: SingleR annotation (Blueprint).
#' `cell_annotation_monaco_singler`: SingleR annotation (Monaco).
#' `subsets_Mito_percent`: Percent of each cell’s total counts coming from mitochondrial genes in a sample.
#' `subsets_Ribo_percent`: Percent of each cell’s total counts coming from ribosomal genes in a sample.
#' `high_mitochondrion`: TRUE if the cell’s mitochondrial percent exceeds the QC cutoff.
#' `high_ribosome`: TRUE if the cell’s ribosomal percent exceeds the QC cutoff.
#' `count_upper_bound`: Count capping threshold used in counts transformation.
#' `inversed_inferred_distribution`: Transformation method used in pre-processing pipeline.
#' `nfeature_expressed_thresh`: Threshold of the number of expressed features per cell.
#' `is_immune`: Curated logical flag for immune-cell context.
#' `file_id_cellNexus_single_cell`: Internal file id for single-cell layers.
#' `file_id_cellNexus_pseudobulk`: Internal file id for pseudobulk layers.
#' `sample_id`: Harmonised sample identifier.
#' `nCount_RNA`: Total RNA counts per cell (sample-aware).
#' `nFeature_expressed_in_sample`: Number of expressed features per cell.
#' `ethnicity_flagging_score`: Supporting score for ethnicity imputation.
#' `low_confidence_ethnicity`: Supporting flag for low-confidence ethnicity calls.
#' `.aggregated_cells`: Post-QC cells combined into each pseudobulk sample.
#' `imputed_ethnicity`: Imputed ethnicity label.
#' `atlas_id`: cellNexus atlas release identifier (internal use).
#'
#' For all fields definitions, please refer to our [documentation site](https://cellnexus.org/)
#'
#' **Possible cache path issues**
#'
#' If your default R cache path includes non-standard characters (e.g. dash
#' because of your user or organisation name), the following error can occur.
#'
#' ```
#' Error in `db_query_fields.DBIConnection()`: ! Can't query fields. Caused by
#' error: ! Parser Error: syntax error at or near "/" LINE 2: FROM
#' /Users/bob/Library/Caches...
#' ```
#'
#' The solution is to choose a different cache, for example
#' ```R
#' get_metadata(cache_directory = path.expand('~'))
#' ```
#'
#' @references Shen, M., Y. Gao, N. Liu, D. Bhuva, M. Milton, J. Henao,
#'   J. Andrews, E. Yang, C. Zhan, N. Liu, S. Si, J. W. Hutchison,
#'   M. H. Shakeel, M. Morgan, A. T. Papenfuss, J. Iskander, J. M. Polo,
#'   and S. Mangiola. "cellNexus: Quality control, annotation, aggregation
#'   and analytical layers for the Human Cell Atlas data." bioRxiv (2026).
#'   doi:10.64898/2026.04.14.718336.
#' @source [Shen et al.,2026](https://www.biorxiv.org/content/10.64898/2026.04.14.718336v3)
get_metadata <- function(cloud_metadata = get_metadata_url("hca_2024"),
                         local_metadata = NULL,
                         cache_directory = get_default_cache_dir(),
                         use_cache = TRUE) {
  # Synchronize remote files.  All cloud paths are passed to sync_remote_files
  # so the integrity check runs on already-cached files too,
  # not only on files that are missing.  sync_remote_files handles the
  # skip-if-intact / re-download-if-corrupt logic internally.
  if (!is.null(cloud_metadata) && length(cloud_metadata) > 0) {
    output_paths <- file.path(cache_directory, basename(cloud_metadata))
    # Size report only for files that genuinely need downloading
    new_files <- !file.exists(output_paths)
    if (any(new_files)) {
      report_file_sizes(cloud_metadata[new_files])
    }
    sync_remote_files(cloud_metadata, output_paths, progress = TRUE)
  }

  if (is.null(cloud_metadata)) all_parquet <- c(local_metadata)
  if (!is.null(cloud_metadata)) {
    all_parquet <- c(
      file.path(
        cache_directory,
        cloud_metadata |>
          basename()
      ),
      local_metadata
    )
  }

  # We try to avoid re-reading a set of parquet files
  # that is identical to a previous set by hashing the file list
  hash <- all_parquet |>
    paste0(collapse = "") |>
    hash_sha256()
  cached_connection <- cache$metadata_table[[hash]]

  if (!is.null(cached_connection) && isTRUE(use_cache)) {
    # If the file list is identical, just re-use the database table
    table <- cached_connection
  } else {
    table <- duckdb() |>
      dbConnect(drv = _, read_only = TRUE) |>
      duckdb_read_parquet(path = all_parquet)
    cache$metadata_table[[hash]] <- table
  }

  restrict_hta_metadata_columns(table, all_parquet)
}

#' Retrieve cellNexus cell communication ligand–receptor strength as a data frame.
#'
#' Downloads a parquet database of the cell communication strength to a local
#' cache, and then opens it as a data frame. It can then be filtered.
#'
#' @param cloud_metadata Character vector of any length. HTTP URL/URLs pointing
#'   to the name and location of parquet database/databases. By default, it points to
#'   cell communication metadata in cellNexus ARDC Nectar Research Cloud.
#'   Assign `NULL` to query local_metadata only if exists.
#' @param local_metadata Optional character vector of any length representing the local
#'   path of parquet database(s).
#' @param cache_directory Optional character vector of length 1. A file path on
#'   your local system to a directory (not a file) that will be used to store
#'   `metadata.parquet`
#' @param use_cache Optional logical scalar. If `TRUE` (the default), and this
#'   function has been called before with the same parameters, then a cached
#'   reference to the table will be returned. If `FALSE`, a new connect138/4.7ion will
#'   be created no matter what.
#' @return A lazy data.frame subclass containing the metadata. You can interact
#'   with this object using most standard dplyr functions. For string matching,
#'   it is recommended that you use `stringr::str_like` to filter character
#'   columns, as `stringr::str_match` will not work.
#' @details
#' The returned table integrates three levels of cell communication
#'   inference from `CellChat`, for each sample:
#'   (i) ligand–receptor–level communication (\code{lr_prob}, \code{lr_pval}),
#'   (ii) pathway-level aggregated signaling (\code{pathway_prob}, \code{pathway_pval}),
#'   (iii) cell-pair–level summaries of communication breadth
#'   (\code{interaction_count} - number of significant LR interactions) and
#'   intensity (\code{interaction_weight} - overall communication strength).
#'
#'   Together, these metrics allow simultaneous assessment of signaling specificity,
#'   pathway dominance, and global communication structure between cell populations.
#' @examples
#' # For fast build purpose only, you do not need to specify anything in the function.
#' communication_meta <- get_cell_communication_strength(
#'   cloud_metadata = get_metadata_url(
#'     "cellNexus_lr_signaling_pathway_strength_DEMO.parquet"
#'   )
#' )
#' @export
get_cell_communication_strength <- function(
  cloud_metadata = get_metadata_url("cellNexus_lr_signaling_pathway_strength.parquet"),
  local_metadata = NULL,
  cache_directory = get_default_cache_dir(),
  use_cache = TRUE
) {
  get_metadata(cloud_metadata, local_metadata, cache_directory, use_cache)
}

#' Returns the atlas version changelog as a tibble
#'
#' Downloads the `atlas_versions.parquet` registry from the cellNexus metadata
#' store, caches it locally, and returns it as an in-memory tibble. Each row
#' describes one atlas data release and its relationship to a CellxGene Census
#' snapshot.
#'
#' The `atlas_id` column in this table corresponds directly to the `atlas_id`
#' column returned by [get_metadata()], so you can join them to find which
#' Census snapshot any cell in your query came from.
#'
#' @param cache Optional character scalar. A local directory used to
#'   cache the downloaded parquet file. Defaults to a temporary directory to
#'   separate from the main cache directory.
#' @return A tibble with columns:
#'   \describe{
#'     \item{atlas_id}{Atlas version identifier, e.g. `"cellxgene_2024/0.1.0"`.
#'       Matches the `atlas_id` column in [get_metadata()].}
#'     \item{census_version}{The CellxGene Census snapshot this atlas was built
#'       from, e.g. `"01-07-2024"`.}
#'     \item{change_type}{One of `"initial"`, `"patch"`, `"minor"`, or
#'       `"major"`. See `ATLAS_VERSIONS.md` for the conventions standards.}
#'     \item{description}{Summary text of what changed in this release.}
#'     \item{modified_at}{Modification date as a character scalar (`"YYYY-MM-DD"`).
#'       By default use `Sys.Date()`}
#'   }
#' @seealso
#' \itemize{
#'   \item CellxGene Census data releases (LTS):
#'   \url{https://chanzuckerberg.github.io/cellxgene-census/cellxgene_census_docsite_data_release_info.html}
#' }
#' @export
#' @examples
#' get_atlas_versions()
#' @references Shen, M., Y. Gao, N. Liu, D. Bhuva, M. Milton, J. Henao,
#'   J. Andrews, E. Yang, C. Zhan, N. Liu, S. Si, J. W. Hutchison,
#'   M. H. Shakeel, M. Morgan, A. T. Papenfuss, J. Iskander, J. M. Polo,
#'   and S. Mangiola. "cellNexus: Quality control, annotation, aggregation
#'   and analytical layers for the Human Cell Atlas data." bioRxiv (2026).
#'   doi:10.64898/2026.04.14.718336.
#' @source [Shen et al.,2026](https://www.biorxiv.org/content/10.64898/2026.04.14.718336v3)
get_atlas_versions <- function(cache = tempdir()) {
  registry_url <- get_metadata_url("atlas_versions.parquet")
  local_path <- file.path(cache, "atlas_versions.parquet")
  sync_remote_file(registry_url,
    local_path,
    overwrite = TRUE
  )
  arrow::read_parquet(local_path)
}

#' @rdname get_census_metadata
#' @param tbl Deprecated. Previously a `tbl_sql` object to join against.
#' @param ... Deprecated arguments, ignored.
#' @importFrom lifecycle deprecate_soft
#' @keywords internal
#' @noRd
join_census_table <- function(tbl,
                              census_version = "2024-07-01",
                              ...) {
  deprecate_soft(
    when = "0.99.27",
    what = "join_census_table()",
    with = "get_census_metadata()"
  )
  get_census_metadata(census_version = census_version)
}

#' Retrieve cell-level metadata from CZ CELLxGENE Census
#'
#' Fetches cell-level metadata for human primary-data cells directly from the
#' CZ CELLxGENE Census using the Long-Term Stable (LTS) release. The result
#' keeps the original Census annotations, including the join keys
#' `dataset_id` and `observation_joinid`, so it can be attached to
#' [get_metadata()].
#'
#' HCA 2024 was built from Census `2024-07-01`. HCA 2025 was built from Census
#' `2025-11-08`.
#'
#' @param census_version A character string specifying the Census LTS version
#'   to query. For available LTS versions see the
#'   [Census release changelog](https://chanzuckerberg.github.io/cellxgene-census/cellxgene_census_docsite_data_release_info.html).
#'   To find the LTS version associated with a specific cellNexus atlas, use
#'   [get_atlas_versions()].
#' @param cache_directory Directory used to cache the packaged Census parquet
#'   table.
#' @param use_cache If `TRUE`, reuse a previously packaged parquet file.
#' @return An Arrow Table of human primary-data cell metadata from the Census.
#' @importFrom cli cli_abort cli_alert_info
#' @keywords internal
#' @noRd
get_census_metadata <- function(census_version = "2024-07-01",
                                cache_directory = get_default_cache_dir(),
                                use_cache = TRUE) {
  if (!is.character(census_version) || length(census_version) != 1L ||
      !nzchar(census_version)) {
    cli_abort("{.arg census_version} must be a single Census LTS version string.")
  }
  if (!requireNamespace("arrow", quietly = TRUE)) {
    cli_abort("The {.pkg arrow} package is required to read Census metadata.")
  }

  packaged_path <- file.path(
    cache_directory, "census_source", paste0("census_obs_", census_version, ".parquet")
  )
  if (isTRUE(use_cache) && file.exists(packaged_path)) {
    census_metadata <- arrow::read_parquet(packaged_path, as_data_frame = FALSE)
    return(mark_census_metadata(census_metadata, packaged_path, census_version))
  }

  if (!nzchar(system.file(package = "cellxgene.census"))) {
    cli_abort(c(
      "The {.pkg cellxgene.census} package is required.",
      "i" = paste0(
        "Install it with: {.code install.packages('cellxgene.census', ",
        "repos = c('https://chanzuckerberg.r-universe.dev', ",
        "'https://cloud.r-project.org'))}"
      )
    ))
  }

  cli_alert_info("Opening Census version {census_version}.")
  open_soma <- getExportedValue("cellxgene.census", "open_soma")
  census <- open_soma(census_version = census_version)
  on.exit(census$close(), add = TRUE)

  metadata <- census$get("census_data")$get("homo_sapiens")$get("obs")

  cli_alert_info("Reading Census obs table.")
  census_metadata <- metadata$read(
    value_filter = "is_primary_data == 'TRUE'"
  )$concat()

  dir.create(dirname(packaged_path), recursive = TRUE, showWarnings = FALSE)
  arrow::write_parquet(census_metadata, packaged_path)
  mark_census_metadata(census_metadata, packaged_path, census_version)
}

#' Keep the cached parquet path with the Census table for lazy joins.
#' @keywords internal
#' @noRd
mark_census_metadata <- function(census_metadata, packaged_path, census_version) {
  attr(census_metadata, "cellnexus_source_parquet") <- packaged_path
  attr(census_metadata, "cellnexus_census_version") <- census_version
  census_metadata
}

#' Retrieve Metadata from CELLxGENE Data Portal
#'
#' @description
#' Queries the CELLxGENE Data Portal database and returns metadata at the
#' specified level of granularity. Requires the \pkg{cellxgenedp} package.
#'
#' @param level Character string specifying the metadata level to retrieve.
#' @param overwrite Additional arguments passed to \code{\link[cellxgenedp]{db}},
#'   such as \code{overwrite = FALSE} to use the cached database.
#'
#' @return A \code{\link[tibble]{tibble}} containing metadata from the
#'   CELLxGENE Data Portal at the requested level. Columns vary by level:
#'   \describe{
#'     \item{\code{"dataset"}}{Includes fields such as dataset ID, title,
#'       organism, tissue, assay, disease, and cell count.}
#'     \item{\code{"collection"}}{Includes fields such as collection ID, name,
#'       description, and publisher metadata.}
#'     \item{\code{"file"}}{Includes fields such as file ID, filename, filetype,
#'       and download URL.}
#'   }
#'
#' @seealso
#' \itemize{
#'   \item \code{\link[cellxgenedp]{datasets}} for the underlying datasets query
#'   \item \code{\link[cellxgenedp]{collections}} for the underlying collections query
#'   \item \code{\link[cellxgenedp]{files}} for the underlying files query
#'   \item \href{https://chanzuckerberg.github.io/cellxgenedp/}{cellxgenedp documentation}
#' }
#'
#' @importFrom cli cli_abort
#' @noRd
#' @keywords internal
get_cellxgene_metadata <- function(level = c("dataset", "collection", "file"),
                                   overwrite = FALSE) {
  if (!requireNamespace("cellxgenedp", quietly = TRUE)) {
    cli::cli_abort(c(
      "The {.pkg cellxgenedp} package is required.",
      "i" = "Install it with: {.code BiocManager::install('cellxgenedp')}"
    ))
  }
  level <- match.arg(level)
  db <- cellxgenedp::db(overwrite)
  switch(level,
    collection = cellxgenedp::collections(db),
    dataset    = cellxgenedp::datasets(db),
    file       = cellxgenedp::files(db)
  )
}
