# Gene Expression Explore

## Overview

The unified pseudobulk AnnData object was pre-generated outside of this
vignette applying quality control and retaining at least 15,000
intersecting genes across samples and hosted on Zenodo to avoid lengthy
recompilation. Download the latest version:
[pseudobulk_se.h5ad](https://zenodo.org/records/22668580/files/pseudobulk_se.h5ad?download=1).
For all versions:
[10.5281/zenodo.22668580](https://zenodo.org/records/22668580).

This page focuses on expression-layer retrieval workflows after metadata
filtering.

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`cellNexus`](https://github.com/MangiolaLaboratory/cellNexus)`)`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`dplyr`](https://dplyr.tidyverse.org)`)`\
\
`metadata`` ``<-`` `[`get_metadata`](https://mangiolalaboratory.github.io/cellNexus/reference/get_metadata.md)`(``cloud_metadata ``=`` ``SAMPLE_DATABASE_URL``)`\
`metadata`` ``<-`` ``metadata`` ``|>`\
`  `[`keep_quality_cells`](https://mangiolalaboratory.github.io/cellNexus/reference/keep_quality_cells.md)`(``)`

## Choose cells through metadata filters

\
`query_metadata`` ``<-`` ``metadata`` ``|>`\
`  ``dplyr``::`[`filter`](https://dplyr.tidyverse.org/reference/filter.html)`(`\
`    ``age_days`` ``>=`` ``40``*``365``,`\
`    ``cell_type_unified_ensemble`` ``==`` ``"cd16 mono"``,`\
`    ``imputed_ethnicity`` ``==`` ``"African American"`\
`  ``)`\
`query_metadata``  `\
`#> # Source:   SQL [?? x 31]`\
`#> # Database: DuckDB 1.4.3 [unknown@Linux 5.14.0-570.159.1.el9_6.x86_64:R 4.5.3/:memory:]`\
`#>    cell_id dataset_id        sample_id feature_count age_days nFeature_expressed_i…¹ nCount_RNA empty_droplet cell_type_unified_en…² is_immune`\
`#>      <dbl> <chr>             <chr>             <int>    <int>                  <int>      <dbl> <lgl>         <chr>                  <lgl>    `\
`#>  1      14 842c6f5d-4a94-4e… 1119f482…         33145    14600                   1547      10.5  FALSE         cd16 mono              TRUE     `\
`#>  2      16 842c6f5d-4a94-4e… 1119f482…         33145    14600                   2438       9.80 FALSE         cd16 mono              TRUE     `\
`#>  3      19 842c6f5d-4a94-4e… 1119f482…         33145    14600                   1876       9.15 FALSE         cd16 mono              TRUE     `\
`#>  4       2 842c6f5d-4a94-4e… 1f755b9b…         33145    14600                   1342       9.40 FALSE         cd16 mono              TRUE     `\
`#>  5      27 842c6f5d-4a94-4e… 22a18c38…         33145    14600                   1743      12.5  FALSE         cd16 mono              TRUE     `\
`#>  6      24 842c6f5d-4a94-4e… b0d0c16e…         33145    14600                   1800    7649.   FALSE         cd16 mono              TRUE     `\
`#>  7      22 842c6f5d-4a94-4e… b0d0c16e…         33145    14600                   1759    7819.   FALSE         cd16 mono              TRUE     `\
`#>  8      21 842c6f5d-4a94-4e… b0d0c16e…         33145    14600                   1552    7367.   FALSE         cd16 mono              TRUE     `\
`#>  9      11 842c6f5d-4a94-4e… bd5f6876…         33145    14600                    399      11.2  FALSE         cd16 mono              TRUE     `\
`#> 10      25 842c6f5d-4a94-4e… 04e410cb…         33145    14600                   1324    6640.   FALSE         cd16 mono              TRUE     `\
`#> 11      24 842c6f5d-4a94-4e… 04e410cb…         33145    14600                   1254    7389.   FALSE         cd16 mono              TRUE     `\
`#> 12       6 842c6f5d-4a94-4e… 49ef9551…         33145    14600                   1771      11.6  FALSE         cd16 mono              TRUE     `\
`#> 13       9 842c6f5d-4a94-4e… 49ef9551…         33145    14600                   1767      12.3  FALSE         cd16 mono              TRUE     `\
`#> # ℹ abbreviated names: ¹​nFeature_expressed_in_sample, ²​cell_type_unified_ensemble`\
`#> # ℹ 21 more variables: subsets_Mito_percent <int>, subsets_Ribo_percent <int>, high_mitochondrion <lgl>, high_ribosome <lgl>, alive <lgl>,`\
`#> #   scDblFinder.class <chr>, file_id_cellNexus_single_cell <chr>, file_id_cellNexus_pseudobulk <chr>, count_upper_bound <dbl>,`\
`#> #   nfeature_expressed_threshold <dbl>, inversed_inferred_distribution <chr>, inferred_distribution <chr>,`\
`#> #   cell_annotation_blueprint_singler <chr>, cell_annotation_monaco_singler <chr>, cell_annotation_azimuth_l2 <chr>,`\
`#> #   ethnicity_flagging_score <dbl>, low_confidence_ethnicity <chr>, .aggregated_cells <int>, imputed_ethnicity <chr>,`\
`` #> #   `max_lt_10,min_lt_0,rounding_error` <chr>, atlas_id <chr> ``

## Retrieve expression by representation

### Single-cell counts

``` r
sce_counts <- query_metadata |>
  get_single_cell_experiment()
#> ℹ Realising metadata.
#> ℹ Synchronising files
#> ℹ Reading files.
#> 
Reading counts ■■■■■■■■■■■■■■■■                  50% | ETA:  1s

                                                                
ℹ Compiling Experiment.
sce_counts
#> # A SingleCellExperiment-tibble abstraction: 13 × 32
#> #  [90mFeatures=33145 | Cells=13 | Assays=counts [0m
#>    .cell dataset_id          sample_id feature_count age_days nFeature_expressed_i…¹ nCount_RNA empty_droplet cell_type_unified_en…² is_immune
#>    <chr> <chr>               <chr>             <int>    <int>                  <int>      <dbl> <lgl>         <chr>                  <lgl>    
#>  1 14_1  842c6f5d-4a94-4eef… 1119f482…         33145    14600                   1547      10.5  FALSE         cd16 mono              TRUE     
#>  2 16_1  842c6f5d-4a94-4eef… 1119f482…         33145    14600                   2438       9.80 FALSE         cd16 mono              TRUE     
#>  3 19_1  842c6f5d-4a94-4eef… 1119f482…         33145    14600                   1876       9.15 FALSE         cd16 mono              TRUE     
#>  4 2_1   842c6f5d-4a94-4eef… 1f755b9b…         33145    14600                   1342       9.40 FALSE         cd16 mono              TRUE     
#>  5 27_1  842c6f5d-4a94-4eef… 22a18c38…         33145    14600                   1743      12.5  FALSE         cd16 mono              TRUE     
#>  6 24_1  842c6f5d-4a94-4eef… b0d0c16e…         33145    14600                   1800    7649.   FALSE         cd16 mono              TRUE     
#>  7 22_1  842c6f5d-4a94-4eef… b0d0c16e…         33145    14600                   1759    7819.   FALSE         cd16 mono              TRUE     
#>  8 21_1  842c6f5d-4a94-4eef… b0d0c16e…         33145    14600                   1552    7367.   FALSE         cd16 mono              TRUE     
#>  9 11_1  842c6f5d-4a94-4eef… bd5f6876…         33145    14600                    399      11.2  FALSE         cd16 mono              TRUE     
#> 10 25_2  842c6f5d-4a94-4eef… 04e410cb…         33145    14600                   1324    6640.   FALSE         cd16 mono              TRUE     
#> 11 24_2  842c6f5d-4a94-4eef… 04e410cb…         33145    14600                   1254    7389.   FALSE         cd16 mono              TRUE     
#> 12 6_2   842c6f5d-4a94-4eef… 49ef9551…         33145    14600                   1771      11.6  FALSE         cd16 mono              TRUE     
#> 13 9_2   842c6f5d-4a94-4eef… 49ef9551…         33145    14600                   1767      12.3  FALSE         cd16 mono              TRUE     
#> # ℹ abbreviated names: ¹​nFeature_expressed_in_sample, ²​cell_type_unified_ensemble
#> # ℹ 22 more variables: subsets_Mito_percent <int>, subsets_Ribo_percent <int>, high_mitochondrion <lgl>, high_ribosome <lgl>, alive <lgl>,
#> #   scDblFinder.class <chr>, file_id_cellNexus_single_cell <chr>, file_id_cellNexus_pseudobulk <chr>, count_upper_bound <dbl>,
#> #   nfeature_expressed_threshold <dbl>, inversed_inferred_distribution <chr>, inferred_distribution <chr>,
#> #   cell_annotation_blueprint_singler <chr>, cell_annotation_monaco_singler <chr>, cell_annotation_azimuth_l2 <chr>,
#> #   ethnicity_flagging_score <dbl>, low_confidence_ethnicity <chr>, .aggregated_cells <int>, imputed_ethnicity <chr>,
#> #   max_lt_10.min_lt_0.rounding_error <chr>, atlas_id <chr>, original_cell_ <chr>
```

### Counts per million

\
`sce_cpm`` ``<-`` ``query_metadata`` ``|>`\
`  `[`get_single_cell_experiment`](https://mangiolalaboratory.github.io/cellNexus/reference/get_single_cell_experiment.md)`(``assays ``=`` ``"cpm"``)`\
`#> ℹ Realising metadata.`\
`#> ℹ Synchronising files`\
`#> ℹ Reading files.`\
`#> ℹ Compiling Experiment.`\
`sce_cpm`\
`#> # A SingleCellExperiment-tibble abstraction: 13 × 32`\
`#> # ``Features=33145 | Cells=13 | Assays=cpm`\
`#>    .cell dataset_id          sample_id feature_count age_days nFeature_expressed_i…¹ nCount_RNA empty_droplet cell_type_unified_en…² is_immune`\
`#>    <chr> <chr>               <chr>             <int>    <int>                  <int>      <dbl> <lgl>         <chr>                  <lgl>    `\
`#>  1 14_1  842c6f5d-4a94-4eef… 1119f482…         33145    14600                   1547      10.5  FALSE         cd16 mono              TRUE     `\
`#>  2 16_1  842c6f5d-4a94-4eef… 1119f482…         33145    14600                   2438       9.80 FALSE         cd16 mono              TRUE     `\
`#>  3 19_1  842c6f5d-4a94-4eef… 1119f482…         33145    14600                   1876       9.15 FALSE         cd16 mono              TRUE     `\
`#>  4 2_1   842c6f5d-4a94-4eef… 1f755b9b…         33145    14600                   1342       9.40 FALSE         cd16 mono              TRUE     `\
`#>  5 27_1  842c6f5d-4a94-4eef… 22a18c38…         33145    14600                   1743      12.5  FALSE         cd16 mono              TRUE     `\
`#>  6 24_1  842c6f5d-4a94-4eef… b0d0c16e…         33145    14600                   1800    7649.   FALSE         cd16 mono              TRUE     `\
`#>  7 22_1  842c6f5d-4a94-4eef… b0d0c16e…         33145    14600                   1759    7819.   FALSE         cd16 mono              TRUE     `\
`#>  8 21_1  842c6f5d-4a94-4eef… b0d0c16e…         33145    14600                   1552    7367.   FALSE         cd16 mono              TRUE     `\
`#>  9 11_1  842c6f5d-4a94-4eef… bd5f6876…         33145    14600                    399      11.2  FALSE         cd16 mono              TRUE     `\
`#> 10 25_2  842c6f5d-4a94-4eef… 04e410cb…         33145    14600                   1324    6640.   FALSE         cd16 mono              TRUE     `\
`#> 11 24_2  842c6f5d-4a94-4eef… 04e410cb…         33145    14600                   1254    7389.   FALSE         cd16 mono              TRUE     `\
`#> 12 6_2   842c6f5d-4a94-4eef… 49ef9551…         33145    14600                   1771      11.6  FALSE         cd16 mono              TRUE     `\
`#> 13 9_2   842c6f5d-4a94-4eef… 49ef9551…         33145    14600                   1767      12.3  FALSE         cd16 mono              TRUE     `\
`#> # ℹ abbreviated names: ¹​nFeature_expressed_in_sample, ²​cell_type_unified_ensemble`\
`#> # ℹ 22 more variables: subsets_Mito_percent <int>, subsets_Ribo_percent <int>, high_mitochondrion <lgl>, high_ribosome <lgl>, alive <lgl>,`\
`#> #   scDblFinder.class <chr>, file_id_cellNexus_single_cell <chr>, file_id_cellNexus_pseudobulk <chr>, count_upper_bound <dbl>,`\
`#> #   nfeature_expressed_threshold <dbl>, inversed_inferred_distribution <chr>, inferred_distribution <chr>,`\
`#> #   cell_annotation_blueprint_singler <chr>, cell_annotation_monaco_singler <chr>, cell_annotation_azimuth_l2 <chr>,`\
`#> #   ethnicity_flagging_score <dbl>, low_confidence_ethnicity <chr>, .aggregated_cells <int>, imputed_ethnicity <chr>,`\
`#> #   max_lt_10.min_lt_0.rounding_error <chr>, atlas_id <chr>, original_cell_ <chr>`

### Pseudobulk

\
`pb_counts`` ``<-`` ``query_metadata`` ``|>`\
`  `[`get_pseudobulk`](https://mangiolalaboratory.github.io/cellNexus/reference/get_pseudobulk.md)`(``)`\
`#> ℹ Realising metadata.`\
`#> ℹ Synchronising files`\
`#> ℹ Reading files.`\
`#> ℹ Compiling Experiment.`\
`pb_counts`\
`#> # A SingleCellExperiment-tibble abstraction: 7 × 27`\
`#> # ``Features=33145 | Cells=7 | Assays=counts`\
`#>   .cell  sample_id cell_type_unified_en…¹ dataset_id feature_count age_days empty_droplet is_immune high_mitochondrion alive scDblFinder.class`\
`#>   <chr>  <chr>     <chr>                  <chr>              <int>    <int> <lgl>         <lgl>     <lgl>              <lgl> <chr>            `\
`#> 1 1119f… 1119f482… cd16 mono              842c6f5d-…         33145    14600 FALSE         TRUE      FALSE              TRUE  singlet          `\
`#> 2 1f755… 1f755b9b… cd16 mono              842c6f5d-…         33145    14600 FALSE         TRUE      FALSE              TRUE  singlet          `\
`#> 3 22a18… 22a18c38… cd16 mono              842c6f5d-…         33145    14600 FALSE         TRUE      FALSE              TRUE  singlet          `\
`#> 4 b0d0c… b0d0c16e… cd16 mono              842c6f5d-…         33145    14600 FALSE         TRUE      FALSE              TRUE  singlet          `\
`#> 5 bd5f6… bd5f6876… cd16 mono              842c6f5d-…         33145    14600 FALSE         TRUE      FALSE              TRUE  singlet          `\
`#> 6 04e41… 04e410cb… cd16 mono              842c6f5d-…         33145    14600 FALSE         TRUE      FALSE              TRUE  singlet          `\
`#> 7 49ef9… 49ef9551… cd16 mono              842c6f5d-…         33145    14600 FALSE         TRUE      FALSE              TRUE  singlet          `\
`#> # ℹ abbreviated name: ¹​cell_type_unified_ensemble`\
`#> # ℹ 16 more variables: file_id_cellNexus_single_cell <chr>, file_id_cellNexus_pseudobulk <chr>, count_upper_bound <dbl>,`\
`#> #   nfeature_expressed_threshold <dbl>, inversed_inferred_distribution <chr>, inferred_distribution <chr>,`\
`#> #   cell_annotation_blueprint_singler <chr>, cell_annotation_monaco_singler <chr>, cell_annotation_azimuth_l2 <chr>,`\
`#> #   ethnicity_flagging_score <dbl>, low_confidence_ethnicity <chr>, .aggregated_cells <int>, imputed_ethnicity <chr>,`\
`#> #   max_lt_10.min_lt_0.rounding_error <chr>, atlas_id <chr>, sample_identifier <chr>`

## Targeted gene queries

\
`# ENSEMBL IDs are expected`\
`sce_gene`` ``<-`` ``query_metadata`` ``|>`\
`  `[`get_single_cell_experiment`](https://mangiolalaboratory.github.io/cellNexus/reference/get_single_cell_experiment.md)`(`\
`    assays ``=`` ``"cpm"``,`\
`    features ``=`` ``"ENSG00000134644"`\
`  ``)`\
`#> ℹ Realising metadata.`\
`#> ℹ Synchronising files`\
`#> ℹ Reading files.`\
`#> ℹ Compiling Experiment.`\
`sce_gene`\
`#> # A SingleCellExperiment-tibble abstraction: 13 × 32`\
`#> # ``Features=1 | Cells=13 | Assays=cpm`\
`#>    .cell dataset_id          sample_id feature_count age_days nFeature_expressed_i…¹ nCount_RNA empty_droplet cell_type_unified_en…² is_immune`\
`#>    <chr> <chr>               <chr>             <int>    <int>                  <int>      <dbl> <lgl>         <chr>                  <lgl>    `\
`#>  1 14_1  842c6f5d-4a94-4eef… 1119f482…         33145    14600                   1547      10.5  FALSE         cd16 mono              TRUE     `\
`#>  2 16_1  842c6f5d-4a94-4eef… 1119f482…         33145    14600                   2438       9.80 FALSE         cd16 mono              TRUE     `\
`#>  3 19_1  842c6f5d-4a94-4eef… 1119f482…         33145    14600                   1876       9.15 FALSE         cd16 mono              TRUE     `\
`#>  4 2_1   842c6f5d-4a94-4eef… 1f755b9b…         33145    14600                   1342       9.40 FALSE         cd16 mono              TRUE     `\
`#>  5 27_1  842c6f5d-4a94-4eef… 22a18c38…         33145    14600                   1743      12.5  FALSE         cd16 mono              TRUE     `\
`#>  6 24_1  842c6f5d-4a94-4eef… b0d0c16e…         33145    14600                   1800    7649.   FALSE         cd16 mono              TRUE     `\
`#>  7 22_1  842c6f5d-4a94-4eef… b0d0c16e…         33145    14600                   1759    7819.   FALSE         cd16 mono              TRUE     `\
`#>  8 21_1  842c6f5d-4a94-4eef… b0d0c16e…         33145    14600                   1552    7367.   FALSE         cd16 mono              TRUE     `\
`#>  9 11_1  842c6f5d-4a94-4eef… bd5f6876…         33145    14600                    399      11.2  FALSE         cd16 mono              TRUE     `\
`#> 10 25_2  842c6f5d-4a94-4eef… 04e410cb…         33145    14600                   1324    6640.   FALSE         cd16 mono              TRUE     `\
`#> 11 24_2  842c6f5d-4a94-4eef… 04e410cb…         33145    14600                   1254    7389.   FALSE         cd16 mono              TRUE     `\
`#> 12 6_2   842c6f5d-4a94-4eef… 49ef9551…         33145    14600                   1771      11.6  FALSE         cd16 mono              TRUE     `\
`#> 13 9_2   842c6f5d-4a94-4eef… 49ef9551…         33145    14600                   1767      12.3  FALSE         cd16 mono              TRUE     `\
`#> # ℹ abbreviated names: ¹​nFeature_expressed_in_sample, ²​cell_type_unified_ensemble`\
`#> # ℹ 22 more variables: subsets_Mito_percent <int>, subsets_Ribo_percent <int>, high_mitochondrion <lgl>, high_ribosome <lgl>, alive <lgl>,`\
`#> #   scDblFinder.class <chr>, file_id_cellNexus_single_cell <chr>, file_id_cellNexus_pseudobulk <chr>, count_upper_bound <dbl>,`\
`#> #   nfeature_expressed_threshold <dbl>, inversed_inferred_distribution <chr>, inferred_distribution <chr>,`\
`#> #   cell_annotation_blueprint_singler <chr>, cell_annotation_monaco_singler <chr>, cell_annotation_azimuth_l2 <chr>,`\
`#> #   ethnicity_flagging_score <dbl>, low_confidence_ethnicity <chr>, .aggregated_cells <int>, imputed_ethnicity <chr>,`\
`#> #   max_lt_10.min_lt_0.rounding_error <chr>, atlas_id <chr>, original_cell_ <chr>`

## Seurat

\
`# Seurat conversion`\
`seurat_obj`` ``<-`` ``query_metadata`` ``|>`\
`  `[`get_seurat`](https://mangiolalaboratory.github.io/cellNexus/reference/get_seurat.md)`(``)`\
`#> ℹ Realising metadata.`\
`#> ℹ Synchronising files`\
`#> ℹ Reading files.`\
`#> ℹ Compiling Experiment.`\
`seurat_obj`\
`#> An object of class Seurat `\
`#> 33145 features across 13 samples within 1 assay `\
`#> Active assay: counts (33145 features, 0 variable features)`\
`#>  2 layers present: counts, data`

## Portable output examples

\
[`saveRDS`](https://rdrr.io/r/base/readRDS.html)`(``sce_counts``, ``"single_cell_counts.rds"``)`\
`HDF5Array``::`[`saveHDF5SummarizedExperiment`](https://rdrr.io/pkg/HDF5Array/man/saveHDF5SummarizedExperiment.html)`(`\
`  ``sce_counts``,`\
`  ``"single_cell_counts"``,`\
`  replace ``=`` ``TRUE``,`\
`  as.sparse ``=`` ``TRUE`\
`)`\
`anndataR``::`[`write_h5ad`](https://anndataR.scverse.org/reference/write_h5ad.html)`(``sce_counts``, ``"single_cell_counts.h5ad"``)`

## Interpretation notes

- Use `counts` for raw-scale abundance.
- Use `cpm` for normalized cross-cell comparisons.
- Use `rank` for ranked signature.
- Use `sct` for normalized cross-cell comparison by
  [`Seurat::SCTransform`](https://satijalab.org/seurat/reference/SCTransform.html).
- Use `pseudobulk` for sample/cell-type aggregation analyses.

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
