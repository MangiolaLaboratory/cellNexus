# Given a data frame of HCA metadata, returns a Seurat object corresponding to the samples in that data frame

Given a data frame of HCA metadata, returns a Seurat object
corresponding to the samples in that data frame

## Usage

``` r
get_seurat(..., download_only = FALSE)
```

## Source

[Shen et
al.,2026](https://www.biorxiv.org/content/10.64898/2026.04.14.718336v3)

## Arguments

- ...:

  Arguments passed on to
  [`get_single_cell_experiment`](https://mangiolalaboratory.github.io/cellNexus/reference/get_single_cell_experiment.md)

  `data`

  :   A data frame containing, at minimum, `cell_id`,
      `file_id_cellNexus_single_cell` and `atlas_id` columns, which
      correspond to a single cell ID, file subdivision for internal use,
      and atlas name in format (e.g cellxgene_2024/0.1.0) for internal
      use. They can be obtained from the
      [`get_metadata()`](https://mangiolalaboratory.github.io/cellNexus/reference/get_metadata.md)
      function. Use
      [`get_atlas_versions()`](https://mangiolalaboratory.github.io/cellNexus/reference/get_atlas_versions.md)
      to download atlas versions data frame.

  `assays`

  :   A character vector of assays to request. Required: there is no
      default. Valid values are `"cpm"`, `"rank"`, and `"sct"`.`"cpm"`
      is counts per million. `"rank"` is suited to signature
      calculations across many cells. `"sct"` is the SCTransform assay
      and includes only quality-controlled cells. Read the package
      documentation to choose an assay.

  `cell_aggregation`

  :   A character vector that specifies which cell aggregation strategy
      should be applied. This will create a corresponding subdirectory
      in the cache directory. Single cell level is applied by default.

  `cache_directory`

  :   An optional character vector of length one. If provided, it should
      indicate a local file path where any remotely accessed files
      should be copied.

  `repository`

  :   A character vector of length one. If provided, it should be an
      HTTP URL pointing to the location where the single cell data is
      stored.

  `features`

  :   An optional character vector of features (ie genes) to return the
      counts for. By default counts for all features will be returned.

- download_only:

  Logical scalar. When `TRUE`, remote files are synchronised to
  `cache_directory` but not read or assembled. Returns
  `invisible(NULL)`. See
  [`get_single_cell_experiment()`](https://mangiolalaboratory.github.io/cellNexus/reference/get_single_cell_experiment.md)
  for details.

## Value

A Seurat object containing the same data as a call to
[`get_single_cell_experiment()`](https://mangiolalaboratory.github.io/cellNexus/reference/get_single_cell_experiment.md),
or `invisible(NULL)` when `download_only = TRUE`. All requested assays
are present in the returned object under their original names (e.g.
`"cpm"`, `"sct"`). `assays` is required and has no default. See
[`get_single_cell_experiment()`](https://mangiolalaboratory.github.io/cellNexus/reference/get_single_cell_experiment.md).

## References

Shen, M., Y. Gao, N. Liu, D. Bhuva, M. Milton, J. Henao, J. Andrews, E.
Yang, C. Zhan, N. Liu, S. Si, J. W. Hutchison, M. H. Shakeel, M. Morgan,
A. T. Papenfuss, J. Iskander, J. M. Polo, and S. Mangiola. "cellNexus:
Quality control, annotation, aggregation and analytical layers for the
Human Cell Atlas data." bioRxiv (2026). doi:10.64898/2026.04.14.718336.

## Examples

``` r
# Use the lightweight sample database URL (for fast checks during development only)
meta <- get_metadata(cloud_metadata = cellNexus::SAMPLE_DATABASE_URL) |> head(2)
seurat <- get_seurat(meta, assays = "cpm")
#> ℹ Realising metadata.
#> ℹ Synchronising files
#> ℹ Reading files.
#> ℹ Compiling Experiment.
```
