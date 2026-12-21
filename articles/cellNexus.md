# cellNexus

[![Lifecycle:maturing](https://img.shields.io/badge/lifecycle-maturing-blue.svg)](https://lifecycle.r-lib.org/articles/stages.html#maturing)

## Introduction

`cellNexus` extends the functionality of `CuratedAtlasQueryR` by
providing a unified interface for querying and accessing the harmonised,
curated, and reannotated CELLxGENE human cell atlas. It enables
reproducible, programmatic exploration of large-scale single-cell
datasets, supporting data retrieval at the cell, sample, and dataset
levels with flexible filtering based on tissue, cell type, experimental
condition, and other metadata. Retrieved data are returned in formats
ready for downstream analysis.

The package integrates over 44 million human cells processed through a
standardised pipeline, including consistent quality control,
normalisation, and unified abundance representations (e.g., single-cell,
counts-per-million, normalised expression, and pseudobulk). This
harmonisation facilitates efficient cross-dataset comparison and
integration.

Data are hosted on the ARDC Nectar Research Cloud, and most functions
access them via web requests; therefore, an active network connection is
required for typical use.

While both cellNexus and CuratedAtlasQueryR rely on precomputed
expression layers, cellNexus adopts a more standardised and transparent
processing workflow. This includes explicit removal of empty droplets
and dead cells, followed by harmonised quality control, normalisation,
and multi-layer data generation, ensuring alignment with evolving
CELLxGENE releases.

![plot of chunk fig-logo](../reference/figures/logo.png)

plot of chunk fig-logo

![plot of chunk fig-funders](../reference/figures/svcf_logo.jpeg)

plot of chunk fig-funders

![plot of chunk fig-funders](../reference/figures/czi_logo.png)

plot of chunk fig-funders

![plot of chunk fig-funders](../reference/figures/bioconductor_logo.jpg)

plot of chunk fig-funders

![plot of chunk fig-funders](../reference/figures/vca_logo.png)

plot of chunk fig-funders

![plot of chunk fig-funders](../reference/figures/nectar_logo.png)

plot of chunk fig-funders

![plot of chunk
fig-funders](../reference/figures/CSL_Limited_logo.svg.png)

plot of chunk fig-funders

## Repositories

#### R API: [here](https://github.com/MangiolaLaboratory/cellNexus)

#### Python API: [here](https://github.com/MangiolaLaboratory/cellNexusPy/)

#### Article code: [here](https://github.com/MangiolaLaboratory/cellNexus_article)

## Query interface

### Installation

\
`devtools``::`[`install_github`](https://devtools.r-lib.org/reference/install-deprecated.html)`(``"MangiolaLaboratory/cellNexus"``)`

### Load the package

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`cellNexus`](https://github.com/MangiolaLaboratory/cellNexus)`)`

### Load additional packages

\
[`suppressPackageStartupMessages`](https://rdrr.io/r/base/message.html)`(``{`\
`  `[`library`](https://rdrr.io/r/base/library.html)`(`[`ggplot2`](https://ggplot2.tidyverse.org)`)`\
`}``)`

### Load and explore the metadata

#### Load the metadata

By default,
[`get_metadata()`](https://mangiolalaboratory.github.io/cellNexus/reference/get_metadata.md)
loads harmonised annotations. Metadata is saved to
[`get_default_cache_dir()`](https://mangiolalaboratory.github.io/cellNexus/reference/get_default_cache_dir.md)
unless a custom path is provided via the cache_directory argument. The
`metadata` variable can then be re-used for all subsequent queries.

The unified pseudobulk AnnData object was pre-generated outside of this
vignette applying quality control and retaining at least 15,000
intersecting genes across samples and hosted on Zenodo to avoid lengthy
recompilation. Download the latest version:
[pseudobulk_se.h5ad](https://zenodo.org/records/22668580/files/pseudobulk_se.h5ad?download=1).
For all versions:
[10.5281/zenodo.22668580](https://zenodo.org/records/22668580).

The following sections demonstrate the metadata, quality control,
generation of normalised counts, and pseudobulk construction for the
specified query.

\
`metadata`` ``<-`` `[`get_metadata`](https://mangiolalaboratory.github.io/cellNexus/reference/get_metadata.md)`(``)`\
`metadata`

    #> # Source:   SQL [?? x 33]
    #> # Database: DuckDB 1.4.3 [unknown@Linux 5.14.0-570.159.1.el9_6.x86_64:R 4.5.3/:memory:]
    #>    cell_id observation_joinid dataset_id             sample_id donor_id feature_count age_days nFeature_expressed_i…¹ nCount_RNA empty_droplet
    #>      <dbl> <chr>              <chr>                  <chr>     <chr>            <int>    <int>                  <int>      <dbl> <lgl>        
    #>  1    7951 V^DVv&wmix         ca46ffe6-0a26-4d8d-82… 86fbf754… Hs254            28675    14965                    670      9708. FALSE        
    #>  2     430 bE&g|Ty{lq         ca46ffe6-0a26-4d8d-82… 86fbf754… Hs254            28675    14965                    576      8940. FALSE        
    #>  3   10537 +P10$OJbtq         ca46ffe6-0a26-4d8d-82… 86fbf754… Hs254            28675    14965                   1846      9878. FALSE        
    #>  4    4681 `rtxaAa~)4         ca46ffe6-0a26-4d8d-82… 86fbf754… Hs254            28675    14965                    642      9520. FALSE        
    #>  5   10538 YTZT;WA*H1         ca46ffe6-0a26-4d8d-82… 86fbf754… Hs254            28675    14965                   1206      9817. FALSE        
    #>  6   11685 q6&?h```1s         ca46ffe6-0a26-4d8d-82… 86fbf754… Hs254            28675    14965                   1378      9663. FALSE        
    #>  7   10539 {Ij`DT8SD?         ca46ffe6-0a26-4d8d-82… 86fbf754… Hs254            28675    14965                    929      9834. FALSE        
    #>  8    4682 s1e`j)^y54         ca46ffe6-0a26-4d8d-82… 86fbf754… Hs254            28675    14965                   2611      9527. FALSE        
    #>  9    4683 0G5XsAaJ&m         ca46ffe6-0a26-4d8d-82… 86fbf754… Hs254            28675    14965                    517      9318. FALSE        
    #> 10   10540 GPsK`oVmW=         ca46ffe6-0a26-4d8d-82… 86fbf754… Hs254            28675    14965                   1218      9649. FALSE        
    #> # ℹ more rows
    #> # ℹ abbreviated name: ¹​nFeature_expressed_in_sample
    #> # ℹ 23 more variables: cell_type_unified_ensemble <chr>, is_immune <lgl>, subsets_Mito_percent <int>, subsets_Ribo_percent <int>,
    #> #   high_mitochondrion <lgl>, high_ribosome <lgl>, alive <lgl>, scDblFinder.class <chr>, file_id_cellNexus_single_cell <chr>,
    #> #   file_id_cellNexus_pseudobulk <chr>, count_upper_bound <dbl>, nfeature_expressed_threshold <dbl>, inversed_inferred_distribution <chr>,
    #> #   inferred_distribution <chr>, cell_annotation_blueprint_singler <chr>, cell_annotation_monaco_singler <chr>,
    #> #   cell_annotation_azimuth_l2 <chr>, ethnicity_flagging_score <dbl>, low_confidence_ethnicity <chr>, .aggregated_cells <int>, …

#### Quality control

cellNexus metadata applies standardised quality control to filter out
empty droplets, dead or damaged cells, doublets, and samples with low
gene counts.

\
`metadata`` ``<-`` ``metadata`` ``|>`\
`  `[`keep_quality_cells`](https://mangiolalaboratory.github.io/cellNexus/reference/keep_quality_cells.md)`(``)`

#### Join Census metadata

Original Census annotations can be retrieved by the function
`get_census_metadata()`, and registered to lazy tibble format by
[DuckDB](https://duckdb.org/docs/current/clients/r)

\
`census_metadata`` ``<-`` ``cellNexus``:::``get_census_metadata``(``"2024-07-01"``)`\
`#> ℹ Opening Census version 2024-07-01.`\
`#> ℹ Reading Census obs table.`\
\
`con`` ``<-`` ``dbplyr``::`[`remote_con`](https://dbplyr.tidyverse.org/reference/remote_name.html)`(``metadata``)`\
\
`duckdb``::`[`duckdb_register_arrow`](https://r.duckdb.org/reference/duckdb_register_arrow.html)`(``con``, ``"census_metadata"``, ``census_metadata``)`\
\
`metadata`` ``<-`` ``metadata`` ``|>`\
`  ``dplyr``::`[`left_join`](https://dplyr.tidyverse.org/reference/mutate-joins.html)`(`[`tbl`](https://dplyr.tidyverse.org/reference/tbl.html)`(``con``, ``"census_metadata"``)`` ``|>`` `\
`                   ``dplyr``::`[`select`](https://dplyr.tidyverse.org/reference/select.html)`(``observation_joinid``, ``dataset_id``, ``tissue``,`\
`                                 ``self_reported_ethnicity``, ``cell_type``, ``assay``,`\
`                                 ``disease``, ``sex``)``)`\
`` #> Joining with `by = join_by(observation_joinid, dataset_id)` ``

#### Explore tissues

\
`metadata`` ``|>`\
`  ``dplyr``::`[`distinct`](https://dplyr.tidyverse.org/reference/distinct.html)`(``tissue``, ``cell_type_unified_ensemble``)`\
`#> # Source:   SQL [?? x 2]`\
`#> # Database: DuckDB 1.4.3 [unknown@Linux 5.14.0-570.159.1.el9_6.x86_64:R 4.5.3/:memory:]`\
`#>    tissue                cell_type_unified_ensemble`\
`#>    <chr>                 <chr>                     `\
`#>  1 sigmoid colon         macrophage                `\
`#>  2 sigmoid colon         glial                     `\
`#>  3 sigmoid colon         cytotoxic                 `\
`#>  4 mesenteric lymph node cd14 mono                 `\
`#>  5 mesenteric lymph node cd4 tem                   `\
`#>  6 mesenteric lymph node cd8 tem                   `\
`#>  7 mesenteric lymph node cd4 th1/th17 em           `\
`#>  8 cortex of kidney      macrophage                `\
`#>  9 renal medulla         plasma                    `\
`#> 10 renal medulla         cd14 mono                 `\
`#> # ℹ more rows`

### Download single-cell RNA sequencing counts

#### Query counts scaled per million

``` r
single_cell_cpm <-
  metadata |>
  dplyr::filter(
    self_reported_ethnicity == "African American" &
      assay == "10x 3' v3" &
      tissue == "breast" &
      cell_type == "T cell"
  ) |>
  get_single_cell_experiment(assays = "cpm")
#> ℹ Realising metadata.
#> ℹ Synchronising files
#> ℹ Reading files.
#> 
Reading cpm ■■■■■■■                           20% | ETA:  8s

Reading cpm ■■■■■■■■■■                        30% | ETA:  7s

Reading cpm ■■■■■■■■■■■■■                     40% | ETA:  6s

Reading cpm ■■■■■■■■■■■■■■■■                  50% | ETA:  5s

Reading cpm ■■■■■■■■■■■■■■■■■■■               60% | ETA:  4s

Reading cpm ■■■■■■■■■■■■■■■■■■■■■■            70% | ETA:  3s

Reading cpm ■■■■■■■■■■■■■■■■■■■■■■■■■         80% | ETA:  2s

Reading cpm ■■■■■■■■■■■■■■■■■■■■■■■■■■■■      90% | ETA:  1s

                                                             
ℹ Compiling Experiment.

single_cell_cpm
#> # A SingleCellExperiment-tibble abstraction: 2,794 × 40
#> #  [90mFeatures=33145 | Cells=2794 | Assays=cpm [0m
#>    .cell observation_joinid dataset_id               sample_id donor_id feature_count age_days nFeature_expressed_i…¹ nCount_RNA empty_droplet
#>    <chr> <chr>              <chr>                    <chr>     <chr>            <int>    <int>                  <int>      <dbl> <lgl>        
#>  1 1_1   I8a42<8st4         842c6f5d-4a94-4eef-8510… 184fa234… P65              33145    14600                   3395      11.8  FALSE        
#>  2 72_1  8wGs7JgUjj         842c6f5d-4a94-4eef-8510… 6b194412… P39              33145    14600                   2548      13.1  FALSE        
#>  3 75_1  F9G7A+GgjA         842c6f5d-4a94-4eef-8510… db5a69ed… P40              33145    14600                   1291    6358.   FALSE        
#>  4 80_1  zz-!e5_XAo         842c6f5d-4a94-4eef-8510… 1de3f3ba… P58              33145    14600                   1749    7047.   FALSE        
#>  5 81_1  -mb&DWckf(         842c6f5d-4a94-4eef-8510… 1de3f3ba… P58              33145    14600                   1993    8181.   FALSE        
#>  6 73_1  z_=CTOs4{z         842c6f5d-4a94-4eef-8510… 4b5e66fa… P39              33145    14600                   2866      10.3  FALSE        
#>  7 74_1  fNzorxA`Mf         842c6f5d-4a94-4eef-8510… 4b5e66fa… P39              33145    14600                   1942       7.58 FALSE        
#>  8 76_1  bTlx!HK=oS         842c6f5d-4a94-4eef-8510… 52ab9222… P58              33145    14600                   1671    6248.   FALSE        
#>  9 77_1  E4g5+)v;AV         842c6f5d-4a94-4eef-8510… 52ab9222… P58              33145    14600                   2340    7749.   FALSE        
#> 10 78_1  +q?29B%2nH         842c6f5d-4a94-4eef-8510… 52ab9222… P58              33145    14600                   1714    8590.   FALSE        
#> # ℹ 2,784 more rows
#> # ℹ abbreviated name: ¹​nFeature_expressed_in_sample
#> # ℹ 30 more variables: cell_type_unified_ensemble <chr>, is_immune <lgl>, subsets_Mito_percent <int>, subsets_Ribo_percent <int>,
#> #   high_mitochondrion <lgl>, high_ribosome <lgl>, alive <lgl>, scDblFinder.class <chr>, file_id_cellNexus_single_cell <chr>,
#> #   file_id_cellNexus_pseudobulk <chr>, count_upper_bound <dbl>, nfeature_expressed_threshold <dbl>, inversed_inferred_distribution <chr>,
#> #   inferred_distribution <chr>, cell_annotation_blueprint_singler <chr>, cell_annotation_monaco_singler <chr>,
#> #   cell_annotation_azimuth_l2 <chr>, ethnicity_flagging_score <dbl>, low_confidence_ethnicity <chr>, .aggregated_cells <int>, …
```

#### Query SCT normalised counts

``` r
single_cell_sct <-
  metadata |>
  dplyr::filter(
    self_reported_ethnicity == "African American" &
      assay == "10x 3' v3" &
      tissue == "breast" &
      cell_type == "T cell"
  ) |>
  get_single_cell_experiment(assays = "sct")
#> ℹ Realising metadata.
#> ℹ Synchronising files
#> ℹ Reading files.
#> 
Reading sct ■■■■                              10% | ETA: 14s

Reading sct ■■■■■■■                           20% | ETA:  9s

Reading sct ■■■■■■■■■■                        30% | ETA:  7s

Reading sct ■■■■■■■■■■■■■                     40% | ETA:  6s

                                                             
! The number of cells in the SingleCellExperiment will be less than the number of cells you have selected from the metadata. Are cell IDs duplicated? Or, do cell IDs correspond to the counts file?
#> Reading sct ■■■■■■■■■■■■■                     40% | ETA:  6s

Reading sct ■■■■■■■■■■■■■■■■                  50% | ETA:  5s

                                                             
! The number of cells in the SingleCellExperiment will be less than the number of cells you have selected from the metadata. Are cell IDs duplicated? Or, do cell IDs correspond to the counts file?
#> Reading sct ■■■■■■■■■■■■■■■■                  50% | ETA:  5s

Reading sct ■■■■■■■■■■■■■■■■■■■               60% | ETA:  4s

Reading sct ■■■■■■■■■■■■■■■■■■■■■■            70% | ETA:  3s

Reading sct ■■■■■■■■■■■■■■■■■■■■■■■■■         80% | ETA:  2s

Reading sct ■■■■■■■■■■■■■■■■■■■■■■■■■■■■      90% | ETA:  1s

                                                             
! cellNexus says: 1601 cell(s) from your metadata are absent from the SCT assay across 2 file(s). This is expected: SCT normalisation is run per sample and may fail for samples with very few cells or extreme count distributions. The returned object contains only cells from samples where SCT succeeded. Affected sample_id(s): 765554078ca8d1eaf2712000c0df0d6f, 8940e0767e7eca1b72d37b4138be2276, a79912cb9aaa8d8c0b1a3cdcc9294f8c.
#> ℹ Compiling Experiment.

single_cell_sct
#> # A SingleCellExperiment-tibble abstraction: 1,193 × 40
#> #  [90mFeatures=33145 | Cells=1193 | Assays=sct [0m
#>    .cell observation_joinid dataset_id               sample_id donor_id feature_count age_days nFeature_expressed_i…¹ nCount_RNA empty_droplet
#>    <chr> <chr>              <chr>                    <chr>     <chr>            <int>    <int>                  <int>      <dbl> <lgl>        
#>  1 76_1  bTlx!HK=oS         842c6f5d-4a94-4eef-8510… 52ab9222… P58              33145    14600                   1671     6248.  FALSE        
#>  2 77_1  E4g5+)v;AV         842c6f5d-4a94-4eef-8510… 52ab9222… P58              33145    14600                   2340     7749.  FALSE        
#>  3 78_1  +q?29B%2nH         842c6f5d-4a94-4eef-8510… 52ab9222… P58              33145    14600                   1714     8590.  FALSE        
#>  4 79_1  zuJ#MBMWy;         842c6f5d-4a94-4eef-8510… 52ab9222… P58              33145    14600                   1506     8041.  FALSE        
#>  5 1_1   I8a42<8st4         842c6f5d-4a94-4eef-8510… 184fa234… P65              33145    14600                   3395       11.8 FALSE        
#>  6 72_1  8wGs7JgUjj         842c6f5d-4a94-4eef-8510… 6b194412… P39              33145    14600                   2548       13.1 FALSE        
#>  7 75_1  F9G7A+GgjA         842c6f5d-4a94-4eef-8510… db5a69ed… P40              33145    14600                   1291     6358.  FALSE        
#>  8 80_1  zz-!e5_XAo         842c6f5d-4a94-4eef-8510… 1de3f3ba… P58              33145    14600                   1749     7047.  FALSE        
#>  9 81_1  -mb&DWckf(         842c6f5d-4a94-4eef-8510… 1de3f3ba… P58              33145    14600                   1993     8181.  FALSE        
#> 10 73_1  z_=CTOs4{z         842c6f5d-4a94-4eef-8510… 4b5e66fa… P39              33145    14600                   2866       10.3 FALSE        
#> # ℹ 1,183 more rows
#> # ℹ abbreviated name: ¹​nFeature_expressed_in_sample
#> # ℹ 30 more variables: cell_type_unified_ensemble <chr>, is_immune <lgl>, subsets_Mito_percent <int>, subsets_Ribo_percent <int>,
#> #   high_mitochondrion <lgl>, high_ribosome <lgl>, alive <lgl>, scDblFinder.class <chr>, file_id_cellNexus_single_cell <chr>,
#> #   file_id_cellNexus_pseudobulk <chr>, count_upper_bound <dbl>, nfeature_expressed_threshold <dbl>, inversed_inferred_distribution <chr>,
#> #   inferred_distribution <chr>, cell_annotation_blueprint_singler <chr>, cell_annotation_monaco_singler <chr>,
#> #   cell_annotation_azimuth_l2 <chr>, ethnicity_flagging_score <dbl>, low_confidence_ethnicity <chr>, .aggregated_cells <int>, …
```

#### Query Ranked counts

``` r
single_cell_rank <-
  metadata |>
  dplyr::filter(
    self_reported_ethnicity == "African American" &
      assay == "10x 3' v3" &
      tissue == "breast" &
      cell_type == "T cell"
  ) |>
  get_single_cell_experiment(assays = "rank")
#> ℹ Realising metadata.
#> ℹ Synchronising files
#> ℹ Downloading 10 files, totalling 0.03 GB
#> ℹ Downloading 10 files in parallel...
#> ℹ Reading files.
#> 
Reading rank ■■■■■■■                           20% | ETA:  6s

Reading rank ■■■■■■■■■■                        30% | ETA:  6s

Reading rank ■■■■■■■■■■■■■                     40% | ETA:  5s

Reading rank ■■■■■■■■■■■■■■■■                  50% | ETA:  4s

Reading rank ■■■■■■■■■■■■■■■■■■■               60% | ETA:  4s

Reading rank ■■■■■■■■■■■■■■■■■■■■■■            70% | ETA:  3s

Reading rank ■■■■■■■■■■■■■■■■■■■■■■■■■         80% | ETA:  2s

Reading rank ■■■■■■■■■■■■■■■■■■■■■■■■■■■■      90% | ETA:  1s

                                                              
ℹ Compiling Experiment.

single_cell_rank
#> # A SingleCellExperiment-tibble abstraction: 2,794 × 40
#> #  [90mFeatures=33145 | Cells=2794 | Assays=rank [0m
#>    .cell observation_joinid dataset_id               sample_id donor_id feature_count age_days nFeature_expressed_i…¹ nCount_RNA empty_droplet
#>    <chr> <chr>              <chr>                    <chr>     <chr>            <int>    <int>                  <int>      <dbl> <lgl>        
#>  1 80_1  zz-!e5_XAo         842c6f5d-4a94-4eef-8510… 1de3f3ba… P58              33145    14600                   1749     7047.  FALSE        
#>  2 81_1  -mb&DWckf(         842c6f5d-4a94-4eef-8510… 1de3f3ba… P58              33145    14600                   1993     8181.  FALSE        
#>  3 76_1  bTlx!HK=oS         842c6f5d-4a94-4eef-8510… 52ab9222… P58              33145    14600                   1671     6248.  FALSE        
#>  4 77_1  E4g5+)v;AV         842c6f5d-4a94-4eef-8510… 52ab9222… P58              33145    14600                   2340     7749.  FALSE        
#>  5 78_1  +q?29B%2nH         842c6f5d-4a94-4eef-8510… 52ab9222… P58              33145    14600                   1714     8590.  FALSE        
#>  6 79_1  zuJ#MBMWy;         842c6f5d-4a94-4eef-8510… 52ab9222… P58              33145    14600                   1506     8041.  FALSE        
#>  7 1_1   I8a42<8st4         842c6f5d-4a94-4eef-8510… 184fa234… P65              33145    14600                   3395       11.8 FALSE        
#>  8 72_1  8wGs7JgUjj         842c6f5d-4a94-4eef-8510… 6b194412… P39              33145    14600                   2548       13.1 FALSE        
#>  9 75_1  F9G7A+GgjA         842c6f5d-4a94-4eef-8510… db5a69ed… P40              33145    14600                   1291     6358.  FALSE        
#> 10 73_1  z_=CTOs4{z         842c6f5d-4a94-4eef-8510… 4b5e66fa… P39              33145    14600                   2866       10.3 FALSE        
#> # ℹ 2,784 more rows
#> # ℹ abbreviated name: ¹​nFeature_expressed_in_sample
#> # ℹ 30 more variables: cell_type_unified_ensemble <chr>, is_immune <lgl>, subsets_Mito_percent <int>, subsets_Ribo_percent <int>,
#> #   high_mitochondrion <lgl>, high_ribosome <lgl>, alive <lgl>, scDblFinder.class <chr>, file_id_cellNexus_single_cell <chr>,
#> #   file_id_cellNexus_pseudobulk <chr>, count_upper_bound <dbl>, nfeature_expressed_threshold <dbl>, inversed_inferred_distribution <chr>,
#> #   inferred_distribution <chr>, cell_annotation_blueprint_singler <chr>, cell_annotation_monaco_singler <chr>,
#> #   cell_annotation_azimuth_l2 <chr>, ethnicity_flagging_score <dbl>, low_confidence_ethnicity <chr>, .aggregated_cells <int>, …
```

#### Query pseudobulk

``` r
pseudobulk_counts <-
  metadata |>
  dplyr::filter(
    assay == "10x 5' v1" &
      tissue == "lung" &
      cell_type == "classical monocyte"
  ) |>
  get_pseudobulk()
#> ℹ Realising metadata.
#> ℹ Synchronising files
#> ℹ Reading files.
#> 
Reading counts ■■■■■                             14% | ETA: 12s

Reading counts ■■■■■■■■■■                        29% | ETA: 12s

Reading counts ■■■■■■■■■■■■■■                    43% | ETA: 21s

Reading counts ■■■■■■■■■■■■■■■■■■                57% | ETA: 14s

Reading counts ■■■■■■■■■■■■■■■■■■■■■■            71% | ETA:  9s

Reading counts ■■■■■■■■■■■■■■■■■■■■■■■■■■■       86% | ETA:  4s

                                                                
! cellNexus says: Not all genes completely overlap across the provided objects. Counts are generated by genes intersection.
#> ℹ Compiling Experiment.

pseudobulk_counts
#> # A SingleCellExperiment-tibble abstraction: 146 × 32
#> #  [90mFeatures=15888 | Cells=146 | Assays=counts [0m
#>    .cell          sample_id cell_type_unified_en…¹ dataset_id donor_id feature_count age_days empty_droplet is_immune high_mitochondrion alive
#>    <chr>          <chr>     <chr>                  <chr>      <chr>            <int>    <int> <lgl>         <lgl>     <lgl>              <lgl>
#>  1 2e8c9911c9bfb… 2e8c9911… cd14 mono              0ba16f4b-… HDBR152…         19979       NA FALSE         TRUE      FALSE              TRUE 
#>  2 0d874636bc714… 0d874636… cd14 mono              1e6a6ef9-… Leader_…         17797    29930 FALSE         TRUE      FALSE              TRUE 
#>  3 0d874636bc714… 0d874636… cd16 mono              1e6a6ef9-… Leader_…         17797    29930 FALSE         TRUE      FALSE              TRUE 
#>  4 0d874636bc714… 0d874636… macrophage             1e6a6ef9-… Leader_…         17797    29930 FALSE         TRUE      FALSE              TRUE 
#>  5 0d874636bc714… 0d874636… monocytic              1e6a6ef9-… Leader_…         17797    29930 FALSE         TRUE      FALSE              TRUE 
#>  6 0d874636bc714… 0d874636… other                  1e6a6ef9-… Leader_…         17797    29930 FALSE         FALSE     FALSE              TRUE 
#>  7 f71af64a552d4… f71af64a… cd14 mono              1e6a6ef9-… Leader_…         17797    27010 FALSE         TRUE      FALSE              TRUE 
#>  8 f71af64a552d4… f71af64a… monocytic              1e6a6ef9-… Leader_…         17797    27010 FALSE         TRUE      FALSE              TRUE 
#>  9 11721339cb1df… 11721339… monocytic              1e6a6ef9-… Leader_…         17797    26645 FALSE         TRUE      FALSE              TRUE 
#> 10 11721339cb1df… 11721339… cd14 mono              1e6a6ef9-… Leader_…         17797    26645 FALSE         TRUE      FALSE              TRUE 
#> # ℹ 136 more rows
#> # ℹ abbreviated name: ¹​cell_type_unified_ensemble
#> # ℹ 21 more variables: scDblFinder.class <chr>, file_id_cellNexus_single_cell <chr>, file_id_cellNexus_pseudobulk <chr>,
#> #   count_upper_bound <dbl>, nfeature_expressed_threshold <dbl>, inversed_inferred_distribution <chr>, inferred_distribution <chr>,
#> #   cell_annotation_azimuth_l2 <chr>, ethnicity_flagging_score <dbl>, low_confidence_ethnicity <chr>, .aggregated_cells <int>,
#> #   imputed_ethnicity <chr>, max_lt_10.min_lt_0.rounding_error <chr>, atlas_id <chr>, tissue <chr>, self_reported_ethnicity <chr>,
#> #   cell_type <chr>, assay <chr>, disease <chr>, sex <chr>, sample_identifier <chr>
```

### Download cell communication metadata

Cell communication metadata was generated based on post-QC cells per
sample using `CellChat v2` method. It uses our harmonised cell type
annotation (cell_type_unified_ensemble) to infer the communication. It
captures inferred communication at both the ligand–receptor pair level
and the signalling pathway level.

- interaction_count: The number of inferred interactions between each
  pair of cell groups.

- interaction_weight: The aggregated communication strength between each
  pair of cell groups.

For definitions of additional annotations, please refer to the CellChat
v2 documentation: <https://github.com/jinworks/CellChat>.

For demonstration purpose, read cell communication metadata from a demo
file here. Users do not need to specify cloud_metadata argument in this
case.

\
[`get_cell_communication_strength`](https://mangiolalaboratory.github.io/cellNexus/reference/get_cell_communication_strength.md)`(``cloud_metadata ``=`` `[`get_metadata_url`](https://mangiolalaboratory.github.io/cellNexus/reference/get_metadata_url.md)`(``"cellNexus_lr_signaling_pathway_strength_DEMO.parquet"``)``)`\
`#> # Source:   SQL [?? x 16]`\
`#> # Database: DuckDB 1.4.3 [unknown@Linux 5.14.0-570.159.1.el9_6.x86_64:R 4.5.3/:memory:]`\
`#>   source target ligand receptor lr_prob lr_pval interaction_name interaction_name_2 pathway_name annotation evidence pathway_prob pathway_pval`\
`#>   <chr>  <chr>  <chr>  <chr>      <dbl>   <dbl> <chr>            <chr>              <chr>        <chr>      <chr>           <dbl>        <dbl>`\
`#> 1 b      b      TGFB1  TGFbR1_… 1.16e-4    1    TGFB1_TGFBR1_TG… TGFB1 - (TGFBR1+T… TGFb         Secreted … KEGG: h…     0.000420        1    `\
`#> 2 b mem… b      TGFB1  TGFbR1_… 8.65e-4    1    TGFB1_TGFBR1_TG… TGFB1 - (TGFBR1+T… TGFb         Secreted … KEGG: h…     0.00185         1    `\
`#> 3 b nai… b      TGFB1  TGFbR1_… 6.96e-4    0.99 TGFB1_TGFBR1_TG… TGFB1 - (TGFBR1+T… TGFb         Secreted … KEGG: h…     0.00146         0.994`\
`#> 4 cd14 … b      TGFB1  TGFbR1_… 2.40e-3    0.81 TGFB1_TGFBR1_TG… TGFB1 - (TGFBR1+T… TGFb         Secreted … KEGG: h…     0.00472         0.924`\
`#> 5 cd4 n… b      TGFB1  TGFbR1_… 9.57e-4    1    TGFB1_TGFBR1_TG… TGFB1 - (TGFBR1+T… TGFb         Secreted … KEGG: h…     0.00201         0.998`\
`#> 6 cd4 t… b      TGFB1  TGFbR1_… 2.42e-3    0.76 TGFB1_TGFBR1_TG… TGFB1 - (TGFBR1+T… TGFb         Secreted … KEGG: h…     0.00467         0.797`\
`#> # ℹ 3 more variables: sample_id <chr>, interaction_count <dbl>, interaction_weight <dbl>`

#### Extract only a subset of genes

This is helpful if just few genes are of interest (e.g ENSG00000134644
(PUM1)), as they can be compared across samples. cellNexus uses ENSEMBL
gene ID(s).

``` r
single_cell_cpm <-
  metadata |>
  dplyr::filter(
    self_reported_ethnicity == "African American" &
      assay == "10x 3' v3" &
      tissue == "breast" &
      cell_type == "T cell"
  ) |>
  get_single_cell_experiment(assays = "cpm", features = "ENSG00000134644")
#> ℹ Realising metadata.
#> ℹ Synchronising files
#> ℹ Reading files.
#> 
Reading cpm ■■■■■■■                           20% | ETA:  7s

Reading cpm ■■■■■■■■■■                        30% | ETA:  9s

Reading cpm ■■■■■■■■■■■■■                     40% | ETA:  7s

Reading cpm ■■■■■■■■■■■■■■■■                  50% | ETA:  7s

Reading cpm ■■■■■■■■■■■■■■■■■■■               60% | ETA:  5s

Reading cpm ■■■■■■■■■■■■■■■■■■■■■■            70% | ETA:  4s

Reading cpm ■■■■■■■■■■■■■■■■■■■■■■■■■         80% | ETA:  3s

Reading cpm ■■■■■■■■■■■■■■■■■■■■■■■■■■■■      90% | ETA:  1s

                                                             
ℹ Compiling Experiment.

single_cell_cpm
#> # A SingleCellExperiment-tibble abstraction: 2,794 × 40
#> #  [90mFeatures=1 | Cells=2794 | Assays=cpm [0m
#>    .cell observation_joinid dataset_id               sample_id donor_id feature_count age_days nFeature_expressed_i…¹ nCount_RNA empty_droplet
#>    <chr> <chr>              <chr>                    <chr>     <chr>            <int>    <int>                  <int>      <dbl> <lgl>        
#>  1 72_1  8wGs7JgUjj         842c6f5d-4a94-4eef-8510… 6b194412… P39              33145    14600                   2548      13.1  FALSE        
#>  2 75_1  F9G7A+GgjA         842c6f5d-4a94-4eef-8510… db5a69ed… P40              33145    14600                   1291    6358.   FALSE        
#>  3 73_1  z_=CTOs4{z         842c6f5d-4a94-4eef-8510… 4b5e66fa… P39              33145    14600                   2866      10.3  FALSE        
#>  4 74_1  fNzorxA`Mf         842c6f5d-4a94-4eef-8510… 4b5e66fa… P39              33145    14600                   1942       7.58 FALSE        
#>  5 80_1  zz-!e5_XAo         842c6f5d-4a94-4eef-8510… 1de3f3ba… P58              33145    14600                   1749    7047.   FALSE        
#>  6 81_1  -mb&DWckf(         842c6f5d-4a94-4eef-8510… 1de3f3ba… P58              33145    14600                   1993    8181.   FALSE        
#>  7 76_1  bTlx!HK=oS         842c6f5d-4a94-4eef-8510… 52ab9222… P58              33145    14600                   1671    6248.   FALSE        
#>  8 77_1  E4g5+)v;AV         842c6f5d-4a94-4eef-8510… 52ab9222… P58              33145    14600                   2340    7749.   FALSE        
#>  9 78_1  +q?29B%2nH         842c6f5d-4a94-4eef-8510… 52ab9222… P58              33145    14600                   1714    8590.   FALSE        
#> 10 79_1  zuJ#MBMWy;         842c6f5d-4a94-4eef-8510… 52ab9222… P58              33145    14600                   1506    8041.   FALSE        
#> # ℹ 2,784 more rows
#> # ℹ abbreviated name: ¹​nFeature_expressed_in_sample
#> # ℹ 30 more variables: cell_type_unified_ensemble <chr>, is_immune <lgl>, subsets_Mito_percent <int>, subsets_Ribo_percent <int>,
#> #   high_mitochondrion <lgl>, high_ribosome <lgl>, alive <lgl>, scDblFinder.class <chr>, file_id_cellNexus_single_cell <chr>,
#> #   file_id_cellNexus_pseudobulk <chr>, count_upper_bound <dbl>, nfeature_expressed_threshold <dbl>, inversed_inferred_distribution <chr>,
#> #   inferred_distribution <chr>, cell_annotation_blueprint_singler <chr>, cell_annotation_monaco_singler <chr>,
#> #   cell_annotation_azimuth_l2 <chr>, ethnicity_flagging_score <dbl>, low_confidence_ethnicity <chr>, .aggregated_cells <int>, …
```

#### Extract the counts as a Seurat object

This convert the H5 SingleCellExperiment to Seurat so it might take long
time and occupy a lot of memory depending on how many cells you are
requesting.

``` r
seurat_cpm <-
  metadata |>
  dplyr::filter(
    self_reported_ethnicity == "African American" &
      assay == "10x 3' v3" &
      tissue == "breast" &
      cell_type == "T cell"
  ) |>
  get_seurat(assays = "cpm")
#> ℹ Realising metadata.
#> ℹ Synchronising files
#> ℹ Reading files.
#> 
Reading cpm ■■■■■■■                           20% | ETA:  7s

Reading cpm ■■■■■■■■■■                        30% | ETA:  8s

Reading cpm ■■■■■■■■■■■■■                     40% | ETA:  6s

Reading cpm ■■■■■■■■■■■■■■■■                  50% | ETA:  6s

Reading cpm ■■■■■■■■■■■■■■■■■■■               60% | ETA:  4s

Reading cpm ■■■■■■■■■■■■■■■■■■■■■■            70% | ETA:  3s

Reading cpm ■■■■■■■■■■■■■■■■■■■■■■■■■         80% | ETA:  2s

Reading cpm ■■■■■■■■■■■■■■■■■■■■■■■■■■■■      90% | ETA:  1s

                                                             
ℹ Compiling Experiment.

seurat_cpm
#> An object of class Seurat 
#> 33145 features across 2794 samples within 1 assay 
#> Active assay: cpm (33145 features, 0 variable features)
#>  2 layers present: counts, data
```

By default, data is downloaded to
[`get_default_cache_dir()`](https://mangiolalaboratory.github.io/cellNexus/reference/get_default_cache_dir.md)
output. If memory is a concern, users can specify a custom path to
metadata and counts `cache_directory` argument. For example,
`get_metadata(cache_directory = "your_own_path")` and
`get_single_cell_experiment(cache_directory = "your_own_path")`.

Same strategy can be applied for functions `get_pseuodbulk()` and
[`get_seurat()`](https://mangiolalaboratory.github.io/cellNexus/reference/get_seurat.md).

### Save your `SingleCellExperiment`

The returned `SingleCellExperiment` can be saved with three modalities,
as `.rds` or as `HDF5` or as `H5AD`.

#### Saving as RDS (fast saving, slow reading)

Saving as `.rds` has the advantage of being fast, and the `.rds` file
occupies very little disk space as it only stores the links to the files
in your cache.

However it has the disadvantage that for big `SingleCellExperiment`
objects, which merge a lot of HDF5 from your
`get_single_cell_experiment`, the display and manipulation is going to
be slow. In addition, an `.rds` saved in this way is not portable: you
will not be able to share it with other users.

\
`single_cell_cpm`` ``|>`\
`  `[`saveRDS`](https://rdrr.io/r/base/readRDS.html)`(``"single_cell_cpm.rds"``)`

#### Saving as HDF5 (slow saving, fast reading)

Saving as `.hdf5` executes any computation on the `SingleCellExperiment`
and writes it to disk as a monolithic `HDF5`. Once this is done,
operations on the `SingleCellExperiment` will be comparatively very
fast. The resulting `.hdf5` file will also be totally portable and
sharable.

However this `.hdf5` has the disadvantage of being larger than the
corresponding `.rds` as it includes a copy of the count information, and
the saving process is going to be slow for large objects.

\
`# ! IMPORTANT if you save 200K+ cells`\
`HDF5Array``::``setAutoBlockSize``(``size ``=`` ``1e+09``)`\
\
`single_cell_cpm`` ``|>`\
`  ``HDF5Array``::`[`saveHDF5SummarizedExperiment`](https://rdrr.io/pkg/HDF5Array/man/saveHDF5SummarizedExperiment.html)`(`\
`    ``"single_cell_cpm"``,`\
`    replace ``=`` ``TRUE``,`\
`    as.sparse ``=`` ``TRUE``,`\
`    verbose ``=`` ``TRUE`\
`  ``)`

#### Saving as H5AD (slow saving, fast reading)

Saving as `.h5ad` executes any computation on the `SingleCellExperiment`
and writes it to disk as a monolithic `H5AD`. The `H5AD` format is the
HDF5 disk representation of the AnnData object and is well-supported in
Python.

However this `.h5ad` saving strategy has a bottleneck of handling
columns with only NA values of a `SingleCellExperiment` metadata.

\
`single_cell_cpm`` ``|>`\
`  ``anndataR``::`[`write_h5ad`](https://anndataR.scverse.org/reference/write_h5ad.html)`(``"single_cell_cpm.h5ad"``,`\
`    compression ``=`` ``"gzip"``,`\
`    verbose ``=`` ``TRUE`\
`  ``)`

### Visualise gene transcription

We can gather all CD14 monocytes cells and plot the distribution of
ENSG00000085265 (FCN1) across all tissues

\
`# Plots with styling`\
`counts`` ``<-`` ``metadata`` ``|>`\
\
`  ``# Filter and subset`\
`  ``dplyr``::`[`filter`](https://dplyr.tidyverse.org/reference/filter.html)`(``cell_type_unified_ensemble`` ``==`` ``"cd14 mono"``)`` ``|>`\
\
`  ``# Get counts per million for FCN1 gene`\
`  `[`get_single_cell_experiment`](https://mangiolalaboratory.github.io/cellNexus/reference/get_single_cell_experiment.md)`(``assays ``=`` ``"cpm"``, features ``=`` ``"ENSG00000085265"``)`` ``|>`\
`  `[`suppressMessages`](https://rdrr.io/r/base/message.html)`(``)`` ``|>`\
\
`  ``# Add feature to table`\
`  ``tidySingleCellExperiment``::``join_features``(``"ENSG00000085265"``, shape ``=`` ``"wide"``)`` ``|>`\
\
`  ``# Rank x axis`\
`  ``tibble``::`[`as_tibble`](https://tibble.tidyverse.org/reference/as_tibble.html)`(``)`` ``|>`\
\
`  ``# Rename to gene symbol`\
`  ``dplyr``::`[`rename`](https://dplyr.tidyverse.org/reference/rename.html)`(``FCN1 ``=`` ``ENSG00000085265``)`\
\
`# Plot by disease`\
`counts`` ``|>`\
`  ``dplyr``::`[`with_groups`](https://dplyr.tidyverse.org/reference/with_groups.html)`(``disease``, ``~`` ``.x`` ``|>`\
`    ``dplyr``::`[`mutate`](https://dplyr.tidyverse.org/reference/mutate.html)`(``median_count ``=`` `[`median`](https://rdrr.io/r/stats/median.html)`(``` `FCN1` ```, rm.na ``=`` ``TRUE``)``)``)`` ``|>`\
\
`  ``# Plot`\
`  `[`ggplot`](https://ggplot2.tidyverse.org/reference/ggplot.html)`(`[`aes`](https://ggplot2.tidyverse.org/reference/aes.html)`(``forcats``::`[`fct_reorder`](https://forcats.tidyverse.org/reference/fct_reorder.html)`(``disease``, ``median_count``, .desc ``=`` ``TRUE``)``, ``` `FCN1` ```, color ``=`` ``dataset_id``)``)`` ``+`\
`  `[`geom_jitter`](https://ggplot2.tidyverse.org/reference/geom_jitter.html)`(``shape ``=`` ``"."``)`` ``+`\
\
`  ``# Style`\
`  `[`guides`](https://ggplot2.tidyverse.org/reference/guides.html)`(``color ``=`` ``"none"``)`` ``+`\
`  `[`scale_y_log10`](https://ggplot2.tidyverse.org/reference/scale_continuous.html)`(``)`` ``+`\
`  `[`theme_bw`](https://ggplot2.tidyverse.org/reference/ggtheme.html)`(``)`` ``+`\
`  `[`theme`](https://ggplot2.tidyverse.org/reference/theme.html)`(``axis.text.x ``=`` `[`element_text`](https://ggplot2.tidyverse.org/reference/element.html)`(``angle ``=`` ``60``, vjust ``=`` ``1``, hjust ``=`` ``1``)``)`` ``+`\
`  `[`xlab`](https://ggplot2.tidyverse.org/reference/labs.html)`(``"Disease"``)`` ``+`\
`  `[`ggtitle`](https://ggplot2.tidyverse.org/reference/labs.html)`(``"FCN1 in CD14 monocytes by disease. Coloured by datasets"``)`\
`#> Warning in scale_y_log10(): log-10 transformation introduced infinite values.`

![plot of chunk plot-fcn1-disease](plot-fcn1-disease-1.png)

plot of chunk plot-fcn1-disease

\
`# Plot by tissue`\
`counts`` ``|>`\
`  ``dplyr``::`[`with_groups`](https://dplyr.tidyverse.org/reference/with_groups.html)`(``tissue``, ``~`` ``.x`` ``|>`\
`    ``dplyr``::`[`mutate`](https://dplyr.tidyverse.org/reference/mutate.html)`(``median_count ``=`` `[`median`](https://rdrr.io/r/stats/median.html)`(``` `FCN1` ```, rm.na ``=`` ``TRUE``)``)``)`` ``|>`\
\
`  ``# Plot`\
`  `[`ggplot`](https://ggplot2.tidyverse.org/reference/ggplot.html)`(`[`aes`](https://ggplot2.tidyverse.org/reference/aes.html)`(`\
`    ``forcats``::`[`fct_reorder`](https://forcats.tidyverse.org/reference/fct_reorder.html)`(``tissue``,`\
`      ``median_count``,`\
`      .desc ``=`` ``TRUE`\
`    ``)``,`\
`    ``` `FCN1` ```,`\
`    color ``=`` ``dataset_id`\
`  ``)``)`` ``+`\
`  `[`geom_jitter`](https://ggplot2.tidyverse.org/reference/geom_jitter.html)`(``shape ``=`` ``"."``)`` ``+`\
\
`  ``# Style`\
`  `[`guides`](https://ggplot2.tidyverse.org/reference/guides.html)`(``color ``=`` ``"none"``)`` ``+`\
`  `[`scale_y_log10`](https://ggplot2.tidyverse.org/reference/scale_continuous.html)`(``)`` ``+`\
`  `[`theme_bw`](https://ggplot2.tidyverse.org/reference/ggtheme.html)`(``)`` ``+`\
`  `[`theme`](https://ggplot2.tidyverse.org/reference/theme.html)`(``axis.text.x ``=`` `[`element_text`](https://ggplot2.tidyverse.org/reference/element.html)`(``angle ``=`` ``60``, vjust ``=`` ``1``, hjust ``=`` ``1``)``)`` ``+`\
`  `[`xlab`](https://ggplot2.tidyverse.org/reference/labs.html)`(``"Tissue"``)`` ``+`\
`  `[`ggtitle`](https://ggplot2.tidyverse.org/reference/labs.html)`(``"FCN1 in CD14 monocytes by tissue. Colored by datasets"``)`` ``+`\
`  `[`theme`](https://ggplot2.tidyverse.org/reference/theme.html)`(``legend.position ``=`` ``"none"``, axis.text.x ``=`` `[`element_text`](https://ggplot2.tidyverse.org/reference/element.html)`(``size ``=`` ``6.5``)``)`\
`#> Warning in scale_y_log10(): log-10 transformation introduced infinite values.`

![plot of chunk plot-fcn1-tissue](plot-fcn1-tissue-1.png)

plot of chunk plot-fcn1-tissue

### Integrate cloud and local metadata

`cellNexus` not only enables users to query our metadata but also allows
integration with your local metadata. Additionally, users can integrate
with your metadata stored in the cloud.

To enable this feature, users must include
`file_id_cellNexus_single_cell` and `atlas_id` (e.g cellxgene/dd-mm-yy)
columns in the metadata. See metadata structure in cellNexus::pbmc3k_sce

\
`# Set up local cache and paths`\
`local_cache`` ``<-`` `[`tempdir`](https://rdrr.io/r/base/tempfile.html)`(``)`\
`layer`` ``<-`` ``"cpm"`\
`meta_path`` ``<-`` `[`file.path`](https://rdrr.io/r/base/file.path.html)`(``local_cache``, ``"pbmc3k_metadata.parquet"``)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``pbmc3k_sce``)`\
\
`# pbmc3k_sce stores a counts assay. Convert it to CPM so the file written`\
`# into the cpm directory contains a cpm assay.`\
`counts_mat`` ``<-`` ``SummarizedExperiment``::`[`assay`](https://rdrr.io/pkg/SummarizedExperiment/man/SummarizedExperiment-class.html)`(``pbmc3k_sce``, ``"counts"``)`\
`cpm_mat`` ``<-`` `[`sweep`](https://rdrr.io/r/base/sweep.html)`(`\
`  `[`as.matrix`](https://rdrr.io/r/base/matrix.html)`(``counts_mat``)``,`\
`  ``2``,`\
`  ``Matrix``::`[`colSums`](https://rdrr.io/pkg/Matrix/man/colSums-methods.html)`(``counts_mat``)`` ``/`` ``1e6``,`\
`  ``"/"`\
`)`\
`pbmc3k_cpm`` ``<-`` ``SingleCellExperiment``::`[`SingleCellExperiment`](https://rdrr.io/pkg/SingleCellExperiment/man/SingleCellExperiment.html)`(``assays ``=`` `[`list`](https://rdrr.io/r/base/list.html)`(``cpm ``=`` ``cpm_mat``)``)`\
\
`# Extract and prepare metadata`\
`pbmc3k_metadata`` ``<-`` ``pbmc3k_sce`` ``|>`\
`  ``S4Vectors``::`[`metadata`](https://rdrr.io/pkg/S4Vectors/man/Annotated-class.html)`(``)`` ``|>`\
`  ``purrr``::`[`pluck`](https://purrr.tidyverse.org/reference/pluck.html)`(``"data"``)`` ``|>`\
`  ``dplyr``::`[`mutate`](https://dplyr.tidyverse.org/reference/mutate.html)`(`\
`    counts_directory ``=`` `[`file.path`](https://rdrr.io/r/base/file.path.html)`(`[`tempdir`](https://rdrr.io/r/base/tempfile.html)`(``)``, ``atlas_id``, ``layer``)``,`\
`    sce_path ``=`` `[`file.path`](https://rdrr.io/r/base/file.path.html)`(``counts_directory``, ``file_id_cellNexus_single_cell``)`\
`  ``)`\
\
`# Get unique paths`\
`counts_directory`` ``<-`` ``pbmc3k_metadata`` ``|>`\
`  ``dplyr``::`[`pull`](https://dplyr.tidyverse.org/reference/pull.html)`(``counts_directory``)`` ``|>`\
`  `[`unique`](https://rdrr.io/r/base/unique.html)`(``)`\
\
`sce_path`` ``<-`` ``pbmc3k_metadata`` ``|>`\
`  ``dplyr``::`[`pull`](https://dplyr.tidyverse.org/reference/pull.html)`(``sce_path``)`` ``|>`\
`  `[`unique`](https://rdrr.io/r/base/unique.html)`(``)`\
\
`# Create directory structure`\
[`dir.create`](https://rdrr.io/r/base/files2.html)`(``counts_directory``, recursive ``=`` ``TRUE``, showWarnings ``=`` ``FALSE``)`\
\
`# Save data to disk`\
`pbmc3k_sce`` ``|>`\
`  ``S4Vectors``::`[`metadata`](https://rdrr.io/pkg/S4Vectors/man/Annotated-class.html)`(``)`` ``|>`\
`  ``purrr``::`[`pluck`](https://purrr.tidyverse.org/reference/pluck.html)`(``"data"``)`` ``|>`\
`  ``arrow``::`[`write_parquet`](https://arrow.apache.org/docs/r/reference/write_parquet.html)`(``meta_path``)`\
\
`# Save the CPM object`\
`pbmc3k_cpm`` ``|>`\
`  ``anndataR``::`[`write_h5ad`](https://anndataR.scverse.org/reference/write_h5ad.html)`(``sce_path``, compression ``=`` ``"gzip"``, mode ``=`` ``"w"``)`

\
`# A cellNexus file`\
`file_id_from_cloud`` ``<-`` ``"e52795dec7b626b6276b867d55328d9f___1.h5ad"`\
`file_id_local`` ``<-`` `[`basename`](https://rdrr.io/r/base/basename.html)`(``sce_path``)`\
\
[`get_metadata`](https://mangiolalaboratory.github.io/cellNexus/reference/get_metadata.md)`(`\
`  cloud_metadata ``=`` ``cellNexus``::`[`SAMPLE_DATABASE_URL`](https://mangiolalaboratory.github.io/cellNexus/reference/SAMPLE_DATABASE_URL.md)`,`\
`  local_metadata ``=`` ``meta_path``,`\
`  cache_directory ``=`` ``local_cache`\
`)`` ``|>`\
`  ``# For illustration purpose, only filter a selected cloud metadata and the saved metadata`\
`  ``dplyr``::`[`filter`](https://dplyr.tidyverse.org/reference/filter.html)`(``file_id_cellNexus_single_cell`` `[`%in%`](https://rdrr.io/r/base/match.html)` `[`c`](https://rdrr.io/r/base/c.html)`(``file_id_from_cloud``, ``file_id_local``)``)`` ``|>`\
`  ``dplyr``::`[`select`](https://dplyr.tidyverse.org/reference/select.html)`(``cell_id``, ``sample_id``, ``dataset_id``, ``cell_type_unified_ensemble``, ``atlas_id``, ``file_id_cellNexus_single_cell``)`` ``|>`\
`  `[`get_single_cell_experiment`](https://mangiolalaboratory.github.io/cellNexus/reference/get_single_cell_experiment.md)`(``cache_directory ``=`` ``local_cache``, assays ``=`` ``"cpm"``)`\
`#> ℹ Realising metadata.`\
`#> ℹ Synchronising files`\
`#> ℹ Reading files.`\
`#> ℹ Compiling Experiment.`\
`#> # A SingleCellExperiment-tibble abstraction: 500 × 7`\
`#> # ``Features=13132 | Cells=500 | Assays=cpm`\
`#>    .cell sample_id dataset_id cell_type_unified_ensemble atlas_id             file_id_cellNexus_single_cell         original_cell_`\
`#>    <chr> <chr>     <chr>      <chr>                      <chr>                <chr>                                 <chr>         `\
`#>  1 1_1   pbmc3k    pbmc3k     Memory CD4 T               cellxgene/03-10-2025 67e196a3c4e145151fc9e06c200e2f7f.h5ad 1             `\
`#>  2 2_1   pbmc3k    pbmc3k     B                          cellxgene/03-10-2025 67e196a3c4e145151fc9e06c200e2f7f.h5ad 2             `\
`#>  3 3_1   pbmc3k    pbmc3k     Memory CD4 T               cellxgene/03-10-2025 67e196a3c4e145151fc9e06c200e2f7f.h5ad 3             `\
`#>  4 4_1   pbmc3k    pbmc3k     CD14+ Mono                 cellxgene/03-10-2025 67e196a3c4e145151fc9e06c200e2f7f.h5ad 4             `\
`#>  5 5_1   pbmc3k    pbmc3k     NK                         cellxgene/03-10-2025 67e196a3c4e145151fc9e06c200e2f7f.h5ad 5             `\
`#>  6 6_1   pbmc3k    pbmc3k     Memory CD4 T               cellxgene/03-10-2025 67e196a3c4e145151fc9e06c200e2f7f.h5ad 6             `\
`#>  7 7_1   pbmc3k    pbmc3k     CD8 T                      cellxgene/03-10-2025 67e196a3c4e145151fc9e06c200e2f7f.h5ad 7             `\
`#>  8 8_1   pbmc3k    pbmc3k     CD8 T                      cellxgene/03-10-2025 67e196a3c4e145151fc9e06c200e2f7f.h5ad 8             `\
`#>  9 9_1   pbmc3k    pbmc3k     Naive CD4 T                cellxgene/03-10-2025 67e196a3c4e145151fc9e06c200e2f7f.h5ad 9             `\
`#> 10 10_1  pbmc3k    pbmc3k     FCGR3A+ Mono               cellxgene/03-10-2025 67e196a3c4e145151fc9e06c200e2f7f.h5ad 10            `\
`#> # ℹ 490 more rows`

## Cell metadata

The complete metadata dictionary for the harmonised fields is available
on the documentation site: [cellNexus
documentation](https://cellnexus.org/).

## Annotational annotations

Optionally, you can explore CELLxGENE metadata to retrieve additional
information, such as the CELLxGENE URL (`explorer_url`), published paper
title (`title`), published date (`published at`), and other
dataset-level, file-level, or collection-level annotations.

This information can be joined with cellNexus metadata when needed. Note
that these additional annotations are not used to produce this vignette.

For example, to explore CELLxGENE dataset-level annotations.

\
`cellNexus``:::``get_cellxgene_metadata``(``"dataset"``)`` ``|>`\
`  ``dplyr``::`[`select`](https://dplyr.tidyverse.org/reference/select.html)`(``dplyr``::`[`where`](https://tidyselect.r-lib.org/reference/where.html)`(``~`` ``!`[`is.list`](https://rdrr.io/r/base/list.html)`(``.x``)``)``)`\
`#> # A tibble: 2,311 × 20`\
`#>    dataset_id         dataset_version_id collection_id cell_count citation default_embedding explorer_url feature_count genetic_perturbation…¹`\
`#>    <chr>              <chr>              <chr>              <int> <chr>    <chr>             <chr>                <int> <lgl>                 `\
`#>  1 ed419b4e-db9b-40f… c8da6eeb-84d7-437… af893e86-8e9…      18011 Publica… X_umap            https://cel…         30172 NA                    `\
`#>  2 aad97cb5-f375-45e… 9db639c3-5c9c-4b8… af893e86-8e9…      11617 Publica… X_umap            https://cel…         30172 NA                    `\
`#>  3 8f10185b-e0b3-46a… 45e411d4-c103-4c2… af893e86-8e9…      53040 Publica… X_umap            https://cel…         30172 NA                    `\
`#>  4 359f7af4-87d4-411… e3c7aa91-5edd-416… af893e86-8e9…      56507 Publica… X_umap            https://cel…         30172 NA                    `\
`#>  5 11ef37ee-2173-458… 5903aa1b-c323-4ae… af893e86-8e9…       7348 Publica… X_umap            https://cel…         30172 NA                    `\
`#>  6 0129dbd9-a7d3-4f6… 7f2413c4-38c2-455… af893e86-8e9…     244474 Publica… X_umap            https://cel…         30172 NA                    `\
`#>  7 00e5dedd-b9b7-43b… 3d0dcefd-cdf2-4b1… af893e86-8e9…      21422 Publica… X_umap            https://cel…         30172 NA                    `\
`#>  8 d68a8b48-abf0-4bd… 83bbeaaf-f5e0-42a… 3a5dbf8a-9b3…     271381 Dataset… X_umap            https://cel…         35477 NA                    `\
`#>  9 e88a8e7c-0586-469… 02e1d36f-3019-49c… 16876983-d45…    4502568 Publica… <NA>              https://cel…         25183 NA                    `\
`#> 10 5fa72b3e-999e-456… 5451683b-f184-4bd… 16876983-d45…    4300000 Publica… <NA>              https://cel…         25183 NA                    `\
`#> # ℹ 2,301 more rows`\
`#> # ℹ abbreviated name: ¹​genetic_perturbation_strategy`\
`#> # ℹ 11 more variables: is_pre_analysis <lgl>, mean_genes_per_cell <dbl>, perturbation_types <chr>, primary_cell_count <int>,`\
`#> #   raw_data_location <chr>, schema_version <chr>, title <chr>, tombstone <lgl>, x_approximate_distribution <chr>, published_at <date>,`\
`#> #   revised_at <date>`

## RNA abundance

The `counts` assay represents RNA abundance on the positive real scale,
without non-linear transformations (e.g., log or square root). In the
original CELLxGENE data, values were provided using a mix of scales and
transformations. The method required to invert these transformations is
recorded in `inverse_transform` column.

The `cpm` assay includes counts per million.

The `sct` assay includes normalised counts by `sctranform`.

## Other representations

The `rank` assay is the representation of each cell’s gene expression
profile where genes are ranked by expression intensity using
`singscore`.

The `pseudobulk` assay includes aggregated RNA abundance for sample and
cell type combination.

The detailed documentation for RNA abundance is available on the
documentation site: [cellNexus documentation](https://cellnexus.org/).

## Session Info

\
[`sessionInfo`](https://rdrr.io/r/utils/sessionInfo.html)`(``)`\
`#> R version 4.5.3 (2026-03-11)`\
`#> Platform: x86_64-pc-linux-gnu`\
`#> Running under: Red Hat Enterprise Linux 9.6 (Plow)`\
`#> `\
`#> Matrix products: default`\
`#> BLAS:   /stornext/System/data/software/rhel/9/base/tools/R/4.5.3/lib64/R/lib/libRblas.so `\
`#> LAPACK: /stornext/System/data/software/rhel/9/base/tools/R/4.5.3/lib64/R/lib/libRlapack.so;  LAPACK version 3.12.1`\
`#> `\
`#> locale:`\
`#>  [1] LC_CTYPE=en_US.UTF-8       LC_NUMERIC=C               LC_TIME=en_US.UTF-8        LC_COLLATE=en_US.UTF-8     LC_MONETARY=en_US.UTF-8   `\
`#>  [6] LC_MESSAGES=en_US.UTF-8    LC_PAPER=en_US.UTF-8       LC_NAME=C                  LC_ADDRESS=C               LC_TELEPHONE=C            `\
`#> [11] LC_MEASUREMENT=en_US.UTF-8 LC_IDENTIFICATION=C       `\
`#> `\
`#> time zone: Australia/Melbourne`\
`#> tzcode source: system (glibc)`\
`#> `\
`#> attached base packages:`\
`#> [1] stats4    stats     graphics  grDevices utils     datasets  methods   base     `\
`#> `\
`#> other attached packages:`\
`#>  [1] BiocStyle_2.38.0            RcppSpdlog_0.0.28           ggplot2_4.0.2               cellNexus_0.99.38          `\
`#>  [5] tibble_3.3.1                SummarizedExperiment_1.40.0 Biobase_2.70.0              GenomicRanges_1.62.1       `\
`#>  [9] Seqinfo_1.0.0               IRanges_2.44.0              S4Vectors_0.48.1            BiocGenerics_0.56.0        `\
`#> [13] generics_0.1.4              MatrixGenerics_1.22.0       matrixStats_1.5.0           shiny_1.13.0               `\
`#> [17] anndataR_1.3.1              testthat_3.3.2              dplyr_1.2.1                `\
`#> `\
`#> loaded via a namespace (and not attached):`\
`#>   [1] bitops_1.0-9                    fs_2.0.1                        spatstat.sparse_3.1-0           xopen_1.0.1                    `\
`#>   [5] fontawesome_0.5.3               devtools_2.5.0                  httr_1.4.8                      RColorBrewer_1.1-3             `\
`#>   [9] tools_4.5.3                     sctransform_0.4.3               backports_1.5.1                 DT_0.34.0                      `\
`#>  [13] utf8_1.2.6                      R6_2.6.1                        HDF5Array_1.38.0                lazyeval_0.2.3                 `\
`#>  [17] uwot_0.2.4                      rhdf5filters_1.22.0             withr_3.0.2                     sp_2.2-1                       `\
`#>  [21] prettyunits_1.2.0               gridExtra_2.3                   nanoarrow_0.8.0                 progressr_0.19.0               `\
`#>  [25] cli_3.6.6                       spatstat.explore_3.8-0          fastDummies_1.7.5               sass_0.4.10                    `\
`#>  [29] Seurat_5.5.0.9002               arrow_23.0.1.2                  S7_0.2.1-1                      spatstat.data_3.1-9            `\
`#>  [33] ggridges_0.5.7                  pbapply_1.7-4                   askpass_1.2.1                   commonmark_2.0.0               `\
`#>  [37] stringdist_0.9.17               parallelly_1.46.1               sessioninfo_1.2.3               RSQLite_2.4.6                  `\
`#>  [41] rstudioapi_0.18.0               ica_1.0-3                       spatstat.random_3.4-5           Matrix_1.7-4                   `\
`#>  [45] fansi_1.0.7                     waldo_0.6.2                     rclipboard_0.2.1                abind_1.4-8                    `\
`#>  [49] lifecycle_1.0.5                 yaml_2.3.12                     BiocFileCache_3.0.0             biocViews_1.78.2               `\
`#>  [53] rhdf5_2.54.1                    SparseArray_1.10.10             Rtsne_0.17                      grid_4.5.3                     `\
`#>  [57] blob_1.3.0                      promises_1.5.0                  dir.expiry_1.18.0               miniUI_0.1.2                   `\
`#>  [61] lattice_0.22-9                  cowplot_1.2.0                   sys_3.4.3                       pillar_1.11.1                  `\
`#>  [65] knitr_1.51                      future.apply_1.20.2             codetools_0.2-20                glue_1.8.0                     `\
`#>  [69] tiledb_0.33.1                   spatstat.univar_3.1-7           data.table_1.18.2.1             tidySingleCellExperiment_1.20.1`\
`#>  [73] vctrs_0.7.3                     png_0.1-9                       spam_2.11-3                     aws.s3_0.3.22                  `\
`#>  [77] rcmdcheck_1.4.0                 gtable_0.3.6                    assertthat_0.2.1                cachem_1.1.0                   `\
`#>  [81] xfun_0.57                       S4Arrays_1.10.1                 mime_0.13                       rsconnect_1.10.1               `\
`#>  [85] survival_3.8-6                  SingleCellExperiment_1.32.0     ellipsis_0.3.3                  fitdistrplus_1.2-6             `\
`#>  [89] ROCR_1.0-12                     tiledbsoma_2.1.2                nlme_3.1-168                    RcppCCTZ_0.2.14                `\
`#>  [93] usethis_3.2.1                   bit64_4.6.0-1                   filelock_1.0.3                  RcppAnnoy_0.0.23               `\
`#>  [97] GenomeInfoDb_1.46.2             rprojroot_2.1.1                 bslib_0.10.0                    irlba_2.3.7                    `\
`#> [101] KernSmooth_2.23-26              otel_0.2.0                      DBI_1.3.0                       zellkonverter_1.20.1           `\
`#> [105] duckdb_1.4.3                    tidyselect_1.2.1                processx_3.8.7                  cellxgene.census_1.16.1        `\
`#> [109] bit_4.6.0                       compiler_4.5.3                  curl_7.0.0                      httr2_1.2.2                    `\
`#> [113] graph_1.88.1                    rjsoncons_1.3.2                 BiocCheck_1.46.3                h5mread_1.2.1                  `\
`#> [117] xml2_1.5.2                      nanotime_0.3.13                 desc_1.4.3                      DelayedArray_0.36.1            `\
`#> [121] plotly_4.12.0                   bookdown_0.46                   checkmate_2.3.4                 scales_1.4.0                   `\
`#> [125] lmtest_0.9-40                   spdl_0.0.5                      RBGL_1.86.0                     callr_3.7.6                    `\
`#> [129] rappdirs_0.3.4                  stringr_1.6.0                   digest_0.6.39                   goftest_1.2-3                  `\
`#> [133] spatstat.utils_3.2-2            rmarkdown_2.31                  basilisk_1.22.0                 XVector_0.50.0                 `\
`#> [137] base64enc_0.1-6                 htmltools_0.5.9                 pkgconfig_2.0.3                 dbplyr_2.5.2                   `\
`#> [141] fastmap_1.2.0                   rlang_1.2.0                     htmlwidgets_1.6.4               UCSC.utils_1.6.1               `\
`#> [145] farver_2.1.2                    jquerylib_0.1.4                 zoo_1.8-15                      jsonlite_2.0.0                 `\
`#> [149] RCurl_1.98-1.18                 magrittr_2.0.5                  credentials_2.0.3               dotCall64_1.2                  `\
`#> [153] patchwork_1.3.2                 Rhdf5lib_1.32.0                 Rcpp_1.1.1-1                    reticulate_1.46.0              `\
`#> [157] stringi_1.8.7                   brio_1.1.5                      MASS_7.3-65                     plyr_1.8.9                     `\
`#> [161] pkgbuild_1.4.8                  parallel_4.5.3                  listenv_0.10.1                  ggrepel_0.9.8                  `\
`#> [165] forcats_1.0.1                   deldir_2.0-4                    splines_4.5.3                   tensor_1.5.1                   `\
`#> [169] ps_1.9.2                        cellxgenedp_1.14.0              RUnit_0.4.33.1                  igraph_2.2.3                   `\
`#> [173] spatstat.geom_3.7-3             RcppHNSW_0.6.0                  reshape2_1.4.5                  pkgload_1.5.1                  `\
`#> [177] XML_3.99-0.23                   ttservice_0.5.3                 evaluate_1.0.5                  SeuratObject_5.4.0             `\
`#> [181] BiocManager_1.30.27             httpuv_1.6.17                   RANN_2.6.2                      tidyr_1.3.2                    `\
`#> [185] openssl_2.4.2                   purrr_1.2.2                     polyclip_1.10-7                 future_1.70.0                  `\
`#> [189] scattermore_1.2                 BiocBaseUtils_1.12.0            xtable_1.8-8                    RSpectra_0.16-2                `\
`#> [193] roxygen2_7.3.3                  later_1.4.8                     viridisLite_0.4.3               gert_2.3.1                     `\
`#> [197] aws.signature_0.6.0             memoise_2.0.1                   cluster_2.1.8.2                 shinyWidgets_0.9.1             `\
`#> [201] globals_0.19.1`
