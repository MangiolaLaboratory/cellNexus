# Sample SingleCellExperiment Object

A sample SingleCellExperiment object created from the pbmc3k dataset for
testing and demonstration purposes. The dataset contains 500 cells with
gene expression data mapped to Ensembl gene IDs and formatted with
cellNexus-compatible metadata structure.

## Format

An object of class `SingleCellExperiment` with:

- assays:

  Gene expression matrix with Ensembl gene IDs as rownames

- colData:

  Cell metadata including sample_id, cell_type_unified_ensemble,
  nCount_RNA, etc.

- metadata:

  List containing 'data' field with cellNexus-formatted metadata
  including:

  - cell_id: Numeric cell index from 1 to 500

  - sample_id: Sample identifier

  - cell_type_unified_ensemble: Cell type annotation

  - nCount_RNA: Number of RNA molecules per cell

  - ident: Seurat cluster identity

  - dataset_id: Dataset identifier

  - file_id_cellNexus_single_cell: Generated file ID for cellNexus

  - atlas_id: Atlas identifier with date

## Source

Created from pbmc3k dataset (SeuratData package)

[Shen et
al.,2026](https://www.biorxiv.org/content/10.64898/2026.04.14.718336v3)

## Details

See `dev/create_pbmc3k_sce.R` for the complete creation script.

## References

Shen, M., Y. Gao, N. Liu, D. Bhuva, M. Milton, J. Henao, J. Andrews, E.
Yang, C. Zhan, N. Liu, S. Si, J. W. Hutchison, M. H. Shakeel, M. Morgan,
A. T. Papenfuss, J. Iskander, J. M. Polo, and S. Mangiola. "cellNexus:
Quality control, annotation, aggregation and analytical layers for the
Human Cell Atlas data." bioRxiv (2026). doi:10.64898/2026.04.14.718336.

## Examples

``` r
data(pbmc3k_sce)
pbmc3k_sce
#> class: SingleCellExperiment 
#> dim: 13132 500 
#> metadata(1): data
#> assays(1): counts
#> rownames(13132): ENSG00000228463 ENSG00000228327 ... ENSG00000273748
#>   ENSG00000278384
#> rowData names(0):
#> colnames(500): 1 2 ... 499 500
#> colData names(8): sample_id nCount_RNA ...
#>   file_id_cellNexus_single_cell atlas_id
#> reducedDimNames(0):
#> mainExpName: RNA
#> altExpNames(0):
# Access metadata
S4Vectors::metadata(pbmc3k_sce)$data
#>     cell_id sample_id nCount_RNA nFeature_RNA cell_type_unified_ensemble  ident
#> 1         1    pbmc3k       2419          779               Memory CD4 T pbmc3k
#> 2         2    pbmc3k       4903         1352                          B pbmc3k
#> 3         3    pbmc3k       3147         1129               Memory CD4 T pbmc3k
#> 4         4    pbmc3k       2639          960                 CD14+ Mono pbmc3k
#> 5         5    pbmc3k        980          521                         NK pbmc3k
#> 6         6    pbmc3k       2163          781               Memory CD4 T pbmc3k
#> 7         7    pbmc3k       2175          782                      CD8 T pbmc3k
#> 8         8    pbmc3k       2260          790                      CD8 T pbmc3k
#> 9         9    pbmc3k       1275          532                Naive CD4 T pbmc3k
#> 10       10    pbmc3k       1103          550               FCGR3A+ Mono pbmc3k
#> 11       11    pbmc3k       3914         1112                          B pbmc3k
#> 12       12    pbmc3k       2388          747                Naive CD4 T pbmc3k
#> 13       13    pbmc3k       2410          864                Naive CD4 T pbmc3k
#> 14       14    pbmc3k       3033         1058                 CD14+ Mono pbmc3k
#> 15       15    pbmc3k       1151          457                Naive CD4 T pbmc3k
#> 16       16    pbmc3k        792          335                Naive CD4 T pbmc3k
#> 17       17    pbmc3k       1347          551                    Unknown pbmc3k
#> 18       18    pbmc3k       1158          567                    Unknown pbmc3k
#> 19       19    pbmc3k       4584         1422                 CD14+ Mono pbmc3k
#> 20       20    pbmc3k       2928         1013               Memory CD4 T pbmc3k
#> 21       21    pbmc3k       4973         1445                          B pbmc3k
#> 22       22    pbmc3k       1268          444                          B pbmc3k
#> 23       23    pbmc3k       3281         1015                          B pbmc3k
#> 24       24    pbmc3k       1102          417                Naive CD4 T pbmc3k
#> 25       25    pbmc3k       2683          877                 CD14+ Mono pbmc3k
#> 26       26    pbmc3k       2319          787                          B pbmc3k
#> 27       27    pbmc3k       1412          508                Naive CD4 T pbmc3k
#> 28       28    pbmc3k       2800          823                Naive CD4 T pbmc3k
#> 29       29    pbmc3k       5676         1541               FCGR3A+ Mono pbmc3k
#> 30       30    pbmc3k       3473          996                Naive CD4 T pbmc3k
#> 31       31    pbmc3k       2811          936               Memory CD4 T pbmc3k
#> 32       32    pbmc3k       4128         1368               FCGR3A+ Mono pbmc3k
#> 33       33    pbmc3k        955          427                Naive CD4 T pbmc3k
#> 34       34    pbmc3k        822          406                          B pbmc3k
#> 35       35    pbmc3k       3208         1017                 CD14+ Mono pbmc3k
#> 36       36    pbmc3k       1760          785               Memory CD4 T pbmc3k
#> 37       37    pbmc3k       2761         1017                 CD14+ Mono pbmc3k
#> 38       38    pbmc3k       2740          749                Naive CD4 T pbmc3k
#> 39       39    pbmc3k       2567          822                 CD14+ Mono pbmc3k
#> 40       40    pbmc3k       2969          980               FCGR3A+ Mono pbmc3k
#> 41       41    pbmc3k       2978          873                Naive CD4 T pbmc3k
#> 42       42    pbmc3k       2641          928                         NK pbmc3k
#> 43       43    pbmc3k       2357          836                      CD8 T pbmc3k
#> 44       44    pbmc3k       3411         1013               Memory CD4 T pbmc3k
#> 45       45    pbmc3k       2178          731                Naive CD4 T pbmc3k
#> 46       46    pbmc3k       2688          877                Naive CD4 T pbmc3k
#> 47       47    pbmc3k       2104          782                Naive CD4 T pbmc3k
#> 48       48    pbmc3k       1799          785               Memory CD4 T pbmc3k
#> 49       49    pbmc3k       2629          788                Naive CD4 T pbmc3k
#> 50       50    pbmc3k       2280          880                 CD14+ Mono pbmc3k
#> 51       51    pbmc3k       2652          800                Naive CD4 T pbmc3k
#> 52       52    pbmc3k       3569         1213               FCGR3A+ Mono pbmc3k
#> 53       53    pbmc3k        688          342                 CD14+ Mono pbmc3k
#> 54       54    pbmc3k       4711         1458               FCGR3A+ Mono pbmc3k
#> 55       55    pbmc3k       3840         1249               FCGR3A+ Mono pbmc3k
#> 56       56    pbmc3k       2343          756                Naive CD4 T pbmc3k
#> 57       57    pbmc3k       2294          835                Naive CD4 T pbmc3k
#> 58       58    pbmc3k       2632          823                          B pbmc3k
#> 59       59    pbmc3k       2294          825                 CD14+ Mono pbmc3k
#> 60       60    pbmc3k       3390         1237               Memory CD4 T pbmc3k
#> 61       61    pbmc3k       3994         1240                 CD14+ Mono pbmc3k
#> 62       62    pbmc3k       5682         1649                 CD14+ Mono pbmc3k
#> 63       63    pbmc3k       2675          843                Naive CD4 T pbmc3k
#> 64       64    pbmc3k       2771          825                Naive CD4 T pbmc3k
#> 65       65    pbmc3k       1246          654                         NK pbmc3k
#> 66       66    pbmc3k       1947          776               FCGR3A+ Mono pbmc3k
#> 67       67    pbmc3k       2076          764                Naive CD4 T pbmc3k
#> 68       68    pbmc3k       4617         1461               FCGR3A+ Mono pbmc3k
#> 69       69    pbmc3k       2048          789               Memory CD4 T pbmc3k
#> 70       70    pbmc3k       2774          868                Naive CD4 T pbmc3k
#> 71       71    pbmc3k       2866          803                Naive CD4 T pbmc3k
#> 72       72    pbmc3k       2913          963                Naive CD4 T pbmc3k
#> 73       73    pbmc3k       2502          799               Memory CD4 T pbmc3k
#> 74       74    pbmc3k       1915          876                         NK pbmc3k
#> 75       75    pbmc3k       1073          419                    Unknown pbmc3k
#> 76       76    pbmc3k       1442          690               Memory CD4 T pbmc3k
#> 77       77    pbmc3k       2148          987                         NK pbmc3k
#> 78       78    pbmc3k       2820          906               Memory CD4 T pbmc3k
#> 79       79    pbmc3k       2070          740                          B pbmc3k
#> 80       80    pbmc3k       1665          620                Naive CD4 T pbmc3k
#> 81       81    pbmc3k       1932          866               Memory CD4 T pbmc3k
#> 82       82    pbmc3k       2874          914                Naive CD4 T pbmc3k
#> 83       83    pbmc3k       2605          967                 CD14+ Mono pbmc3k
#> 84       84    pbmc3k       2122          801                 CD14+ Mono pbmc3k
#> 85       85    pbmc3k       1840          732                      CD8 T pbmc3k
#> 86       86    pbmc3k       1289          554                 CD14+ Mono pbmc3k
#> 87       87    pbmc3k       2102          789               Memory CD4 T pbmc3k
#> 88       88    pbmc3k       2326          857                 CD14+ Mono pbmc3k
#> 89       89    pbmc3k       2335          899                          B pbmc3k
#> 90       90    pbmc3k       1864          674                Naive CD4 T pbmc3k
#> 91       91    pbmc3k        780          397                Naive CD4 T pbmc3k
#> 92       92    pbmc3k       1437          660                          B pbmc3k
#> 93       93    pbmc3k       1125          563                          B pbmc3k
#> 94       94    pbmc3k       2314          785                Naive CD4 T pbmc3k
#> 95       95    pbmc3k       2309          859                 CD14+ Mono pbmc3k
#> 96       96    pbmc3k       1345          567                          B pbmc3k
#> 97       97    pbmc3k        878          412                          B pbmc3k
#> 98       98    pbmc3k       3116         1042                 CD14+ Mono pbmc3k
#> 99       99    pbmc3k       4019         1202                 CD14+ Mono pbmc3k
#> 100     100    pbmc3k       2117          700                Naive CD4 T pbmc3k
#> 101     101    pbmc3k       4058         1256                 CD14+ Mono pbmc3k
#> 102     102    pbmc3k       2762          928                 CD14+ Mono pbmc3k
#> 103     103    pbmc3k       3062         1078                         DC pbmc3k
#> 104     104    pbmc3k       2279          937                         NK pbmc3k
#> 105     105    pbmc3k        642          316                 CD14+ Mono pbmc3k
#> 106     106    pbmc3k       2478          898               Memory CD4 T pbmc3k
#> 107     107    pbmc3k       2168          916                         NK pbmc3k
#> 108     108    pbmc3k       1684          857                         NK pbmc3k
#> 109     109    pbmc3k       3235          899                          B pbmc3k
#> 110     110    pbmc3k        803          390                Naive CD4 T pbmc3k
#> 111     111    pbmc3k       6153         1713                          B pbmc3k
#> 112     112    pbmc3k       2764          819                Naive CD4 T pbmc3k
#> 113     113    pbmc3k       7064         1871                         DC pbmc3k
#> 114     114    pbmc3k       1535          657                 CD14+ Mono pbmc3k
#> 115     115    pbmc3k       2110          790                Naive CD4 T pbmc3k
#> 116     116    pbmc3k        908          477                Naive CD4 T pbmc3k
#> 117     117    pbmc3k       1789          768               Memory CD4 T pbmc3k
#> 118     118    pbmc3k       1047          480                 CD14+ Mono pbmc3k
#> 119     119    pbmc3k       2102          818               FCGR3A+ Mono pbmc3k
#> 120     120    pbmc3k       3131          866                Naive CD4 T pbmc3k
#> 121     121    pbmc3k       1494          600                          B pbmc3k
#> 122     122    pbmc3k       3668         1185               FCGR3A+ Mono pbmc3k
#> 123     123    pbmc3k       2046          648                Naive CD4 T pbmc3k
#> 124     124    pbmc3k       2075          774                      CD8 T pbmc3k
#> 125     125    pbmc3k       1870          699                 CD14+ Mono pbmc3k
#> 126     126    pbmc3k       1773          640                          B pbmc3k
#> 127     127    pbmc3k       2385          855                      CD8 T pbmc3k
#> 128     128    pbmc3k       2587          830               Memory CD4 T pbmc3k
#> 129     129    pbmc3k        967          387                Naive CD4 T pbmc3k
#> 130     130    pbmc3k        715          351                    Unknown pbmc3k
#> 131     131    pbmc3k       1874          710                 CD14+ Mono pbmc3k
#> 132     132    pbmc3k        659          341                          B pbmc3k
#> 133     133    pbmc3k       1723          892                         NK pbmc3k
#> 134     134    pbmc3k       3251          933                Naive CD4 T pbmc3k
#> 135     135    pbmc3k       1523          604                Naive CD4 T pbmc3k
#> 136     136    pbmc3k       3368         1007                Naive CD4 T pbmc3k
#> 137     137    pbmc3k       3282          980                Naive CD4 T pbmc3k
#> 138     138    pbmc3k       1838          679                      CD8 T pbmc3k
#> 139     139    pbmc3k       1572          603                          B pbmc3k
#> 140     140    pbmc3k       2334          862               FCGR3A+ Mono pbmc3k
#> 141     141    pbmc3k       3264         1030               Memory CD4 T pbmc3k
#> 142     142    pbmc3k       2759          886               Memory CD4 T pbmc3k
#> 143     143    pbmc3k       1604          601                Naive CD4 T pbmc3k
#> 144     144    pbmc3k       1500          609                          B pbmc3k
#> 145     145    pbmc3k       3309         1118               Memory CD4 T pbmc3k
#> 146     146    pbmc3k       1745          667                      CD8 T pbmc3k
#> 147     147    pbmc3k       1815          793                         NK pbmc3k
#> 148     148    pbmc3k       2874          960                          B pbmc3k
#> 149     149    pbmc3k       1861          753                      CD8 T pbmc3k
#> 150     150    pbmc3k       1457          637                      CD8 T pbmc3k
#> 151     151    pbmc3k       2804         1031                          B pbmc3k
#> 152     152    pbmc3k       2440          776                Naive CD4 T pbmc3k
#> 153     153    pbmc3k       2533          860                 CD14+ Mono pbmc3k
#> 154     154    pbmc3k       1753          824                         NK pbmc3k
#> 155     155    pbmc3k       1953          850                      CD8 T pbmc3k
#> 156     156    pbmc3k       1894          743                Naive CD4 T pbmc3k
#> 157     157    pbmc3k       2581          857               Memory CD4 T pbmc3k
#> 158     158    pbmc3k       3166          923                Naive CD4 T pbmc3k
#> 159     159    pbmc3k       3553         1228                 CD14+ Mono pbmc3k
#> 160     160    pbmc3k       2147          804                Naive CD4 T pbmc3k
#> 161     161    pbmc3k       2183          715                Naive CD4 T pbmc3k
#> 162     162    pbmc3k       1709          667                         NK pbmc3k
#> 163     163    pbmc3k       1918          779                      CD8 T pbmc3k
#> 164     164    pbmc3k       3092         1194                 CD14+ Mono pbmc3k
#> 165     165    pbmc3k       2866          888                          B pbmc3k
#> 166     166    pbmc3k       4432         1266                 CD14+ Mono pbmc3k
#> 167     167    pbmc3k       2224          872                          B pbmc3k
#> 168     168    pbmc3k       2380          846                 CD14+ Mono pbmc3k
#> 169     169    pbmc3k       1958          780                      CD8 T pbmc3k
#> 170     170    pbmc3k       3037          958                          B pbmc3k
#> 171     171    pbmc3k       2209          803               Memory CD4 T pbmc3k
#> 172     172    pbmc3k       1286          554                      CD8 T pbmc3k
#> 173     173    pbmc3k       1207          603                      CD8 T pbmc3k
#> 174     174    pbmc3k       2142          782                Naive CD4 T pbmc3k
#> 175     175    pbmc3k       3047          978                Naive CD4 T pbmc3k
#> 176     176    pbmc3k       1130          537                    Unknown pbmc3k
#> 177     177    pbmc3k       3321          909               Memory CD4 T pbmc3k
#> 178     178    pbmc3k       2738          935               Memory CD4 T pbmc3k
#> 179     179    pbmc3k       2995          996                 CD14+ Mono pbmc3k
#> 180     180    pbmc3k       2672          960               Memory CD4 T pbmc3k
#> 181     181    pbmc3k       4510         1313                         DC pbmc3k
#> 182     182    pbmc3k       2568          798                Naive CD4 T pbmc3k
#> 183     183    pbmc3k       2710          995                    Unknown pbmc3k
#> 184     184    pbmc3k       3465         1110               Memory CD4 T pbmc3k
#> 185     185    pbmc3k       1730          676                          B pbmc3k
#> 186     186    pbmc3k       1799          774                          B pbmc3k
#> 187     187    pbmc3k       3970         1295               FCGR3A+ Mono pbmc3k
#> 188     188    pbmc3k       1972          656                          B pbmc3k
#> 189     189    pbmc3k       2017          624                Naive CD4 T pbmc3k
#> 190     190    pbmc3k       4094         1313               FCGR3A+ Mono pbmc3k
#> 191     191    pbmc3k        954          466                 CD14+ Mono pbmc3k
#> 192     192    pbmc3k       2326          936                         NK pbmc3k
#> 193     193    pbmc3k       2384          977                         NK pbmc3k
#> 194     194    pbmc3k       2104          778               Memory CD4 T pbmc3k
#> 195     195    pbmc3k       4144         1310                 CD14+ Mono pbmc3k
#> 196     196    pbmc3k        947          431                Naive CD4 T pbmc3k
#> 197     197    pbmc3k       1622          577                          B pbmc3k
#> 198     198    pbmc3k       2316          849               Memory CD4 T pbmc3k
#> 199     199    pbmc3k       1845          734                          B pbmc3k
#> 200     200    pbmc3k       2163          798                      CD8 T pbmc3k
#> 201     201    pbmc3k       1869          890                         NK pbmc3k
#> 202     202    pbmc3k        551          299                    Unknown pbmc3k
#> 203     203    pbmc3k       2021          857                      CD8 T pbmc3k
#> 204     204    pbmc3k       1768          719                      CD8 T pbmc3k
#> 205     205    pbmc3k       1806          820                         NK pbmc3k
#> 206     206    pbmc3k       1523          680               Memory CD4 T pbmc3k
#> 207     207    pbmc3k       2057          951                      CD8 T pbmc3k
#> 208     208    pbmc3k       2314          889                 CD14+ Mono pbmc3k
#> 209     209    pbmc3k       3651         1264                      CD8 T pbmc3k
#> 210     210    pbmc3k       2310          918                      CD8 T pbmc3k
#> 211     211    pbmc3k       2137          797               Memory CD4 T pbmc3k
#> 212     212    pbmc3k       1981          830               Memory CD4 T pbmc3k
#> 213     213    pbmc3k       1046          496                 CD14+ Mono pbmc3k
#> 214     214    pbmc3k       4431         1472               FCGR3A+ Mono pbmc3k
#> 215     215    pbmc3k       2727          846                Naive CD4 T pbmc3k
#> 216     216    pbmc3k       2219          868                      CD8 T pbmc3k
#> 217     217    pbmc3k       1885         1058                         NK pbmc3k
#> 218     218    pbmc3k       1008          488                Naive CD4 T pbmc3k
#> 219     219    pbmc3k       2068          895                      CD8 T pbmc3k
#> 220     220    pbmc3k       2161          831                      CD8 T pbmc3k
#> 221     221    pbmc3k       2131          864                      CD8 T pbmc3k
#> 222     222    pbmc3k        963          418                Naive CD4 T pbmc3k
#> 223     223    pbmc3k       2273          855                 CD14+ Mono pbmc3k
#> 224     224    pbmc3k       2502          906                 CD14+ Mono pbmc3k
#> 225     225    pbmc3k       2165          791                Naive CD4 T pbmc3k
#> 226     226    pbmc3k       2147          756                          B pbmc3k
#> 227     227    pbmc3k       2046          769                Naive CD4 T pbmc3k
#> 228     228    pbmc3k       1560          688                    Unknown pbmc3k
#> 229     229    pbmc3k       2848          955                Naive CD4 T pbmc3k
#> 230     230    pbmc3k       3715         1189                 CD14+ Mono pbmc3k
#> 231     231    pbmc3k       2114          679                Naive CD4 T pbmc3k
#> 232     232    pbmc3k       1457          524                Naive CD4 T pbmc3k
#> 233     233    pbmc3k       2856          904                Naive CD4 T pbmc3k
#> 234     234    pbmc3k       1176          505                Naive CD4 T pbmc3k
#> 235     235    pbmc3k       2530          849                Naive CD4 T pbmc3k
#> 236     236    pbmc3k       1936          775                      CD8 T pbmc3k
#> 237     237    pbmc3k       1979          793                Naive CD4 T pbmc3k
#> 238     238    pbmc3k       2008          747                Naive CD4 T pbmc3k
#> 239     239    pbmc3k       2569          951               Memory CD4 T pbmc3k
#> 240     240    pbmc3k       1730          643                          B pbmc3k
#> 241     241    pbmc3k       3869         1275               FCGR3A+ Mono pbmc3k
#> 242     242    pbmc3k       2444          827                Naive CD4 T pbmc3k
#> 243     243    pbmc3k       1223          480                 CD14+ Mono pbmc3k
#> 244     244    pbmc3k       3415          969                Naive CD4 T pbmc3k
#> 245     245    pbmc3k       2709         1109               Memory CD4 T pbmc3k
#> 246     246    pbmc3k       1647          648                Naive CD4 T pbmc3k
#> 247     247    pbmc3k       1704          805                      CD8 T pbmc3k
#> 248     248    pbmc3k       3562         1222               FCGR3A+ Mono pbmc3k
#> 249     249    pbmc3k       2975         1022               Memory CD4 T pbmc3k
#> 250     250    pbmc3k       1973          666                          B pbmc3k
#> 251     251    pbmc3k        986          489                 CD14+ Mono pbmc3k
#> 252     252    pbmc3k        863          390                Naive CD4 T pbmc3k
#> 253     253    pbmc3k        556          338                   Platelet pbmc3k
#> 254     254    pbmc3k       2872         1111                 CD14+ Mono pbmc3k
#> 255     255    pbmc3k       2388          836               Memory CD4 T pbmc3k
#> 256     256    pbmc3k       5534         1546                 CD14+ Mono pbmc3k
#> 257     257    pbmc3k       2495          840                Naive CD4 T pbmc3k
#> 258     258    pbmc3k       1508          581                          B pbmc3k
#> 259     259    pbmc3k       2157          747                Naive CD4 T pbmc3k
#> 260     260    pbmc3k       6083         1852                         DC pbmc3k
#> 261     261    pbmc3k       1727          735               Memory CD4 T pbmc3k
#> 262     262    pbmc3k       1244          487                          B pbmc3k
#> 263     263    pbmc3k       2845         1014                 CD14+ Mono pbmc3k
#> 264     264    pbmc3k       1443          584               FCGR3A+ Mono pbmc3k
#> 265     265    pbmc3k       1936          795               Memory CD4 T pbmc3k
#> 266     266    pbmc3k       1908          768                          B pbmc3k
#> 267     267    pbmc3k       1190          490                          B pbmc3k
#> 268     268    pbmc3k       4056         1303               FCGR3A+ Mono pbmc3k
#> 269     269    pbmc3k       2425          894               Memory CD4 T pbmc3k
#> 270     270    pbmc3k       1789          686                Naive CD4 T pbmc3k
#> 271     271    pbmc3k       1788          601                Naive CD4 T pbmc3k
#> 272     272    pbmc3k       1968          771                      CD8 T pbmc3k
#> 273     273    pbmc3k       1523          703                   Platelet pbmc3k
#> 274     274    pbmc3k       1869          891                         NK pbmc3k
#> 275     275    pbmc3k        835          445                    Unknown pbmc3k
#> 276     276    pbmc3k       3055         1168                 CD14+ Mono pbmc3k
#> 277     277    pbmc3k       4144         1374                 CD14+ Mono pbmc3k
#> 278     278    pbmc3k       3695         1188                 CD14+ Mono pbmc3k
#> 279     279    pbmc3k       1734          890                         NK pbmc3k
#> 280     280    pbmc3k       8875         2413                   Platelet pbmc3k
#> 281     281    pbmc3k        795          354                Naive CD4 T pbmc3k
#> 282     282    pbmc3k       7062         1852                          B pbmc3k
#> 283     283    pbmc3k       4076         1316               FCGR3A+ Mono pbmc3k
#> 284     284    pbmc3k       2011          700                Naive CD4 T pbmc3k
#> 285     285    pbmc3k       2793          823                          B pbmc3k
#> 286     286    pbmc3k       2314          736                Naive CD4 T pbmc3k
#> 287     287    pbmc3k       7928         1991                         DC pbmc3k
#> 288     288    pbmc3k       2758          888                Naive CD4 T pbmc3k
#> 289     289    pbmc3k       3052         1033               Memory CD4 T pbmc3k
#> 290     290    pbmc3k       1257          543                          B pbmc3k
#> 291     291    pbmc3k       3619         1186                          B pbmc3k
#> 292     292    pbmc3k       1604          656                         NK pbmc3k
#> 293     293    pbmc3k       3065         1055                 CD14+ Mono pbmc3k
#> 294     294    pbmc3k       2245          818               Memory CD4 T pbmc3k
#> 295     295    pbmc3k       2632          977               Memory CD4 T pbmc3k
#> 296     296    pbmc3k       1606          632                Naive CD4 T pbmc3k
#> 297     297    pbmc3k       1227          598                         NK pbmc3k
#> 298     298    pbmc3k       1687          690                          B pbmc3k
#> 299     299    pbmc3k        602          310                 CD14+ Mono pbmc3k
#> 300     300    pbmc3k       2243          803                 CD14+ Mono pbmc3k
#> 301     301    pbmc3k       2143          741                Naive CD4 T pbmc3k
#> 302     302    pbmc3k       1102          560               Memory CD4 T pbmc3k
#> 303     303    pbmc3k       2772         1071               FCGR3A+ Mono pbmc3k
#> 304     304    pbmc3k       2432          844               Memory CD4 T pbmc3k
#> 305     305    pbmc3k       2603          881                          B pbmc3k
#> 306     306    pbmc3k       2144          840                      CD8 T pbmc3k
#> 307     307    pbmc3k       2367          815                Naive CD4 T pbmc3k
#> 308     308    pbmc3k       2162          768                Naive CD4 T pbmc3k
#> 309     309    pbmc3k       1954          974                         NK pbmc3k
#> 310     310    pbmc3k       2154          985                         NK pbmc3k
#> 311     311    pbmc3k       2151          818               FCGR3A+ Mono pbmc3k
#> 312     312    pbmc3k       2613          956                 CD14+ Mono pbmc3k
#> 313     313    pbmc3k       1654          639                          B pbmc3k
#> 314     314    pbmc3k       3068         1012               Memory CD4 T pbmc3k
#> 315     315    pbmc3k       2388          926               Memory CD4 T pbmc3k
#> 316     316    pbmc3k       2535          794                Naive CD4 T pbmc3k
#> 317     317    pbmc3k       1865          751                      CD8 T pbmc3k
#> 318     318    pbmc3k       1944          791                      CD8 T pbmc3k
#> 319     319    pbmc3k        810          365                Naive CD4 T pbmc3k
#> 320     320    pbmc3k       1213          539                      CD8 T pbmc3k
#> 321     321    pbmc3k       1764          752                 CD14+ Mono pbmc3k
#> 322     322    pbmc3k       2149          769                          B pbmc3k
#> 323     323    pbmc3k       1946          649                          B pbmc3k
#> 324     324    pbmc3k       2196          946               Memory CD4 T pbmc3k
#> 325     325    pbmc3k       2254          771                Naive CD4 T pbmc3k
#> 326     326    pbmc3k       2027          823               Memory CD4 T pbmc3k
#> 327     327    pbmc3k       1828          743                          B pbmc3k
#> 328     328    pbmc3k       2166          836               Memory CD4 T pbmc3k
#> 329     329    pbmc3k       1909          721                 CD14+ Mono pbmc3k
#> 330     330    pbmc3k       1541          640                Naive CD4 T pbmc3k
#> 331     331    pbmc3k       2627          923                 CD14+ Mono pbmc3k
#> 332     332    pbmc3k       3301         1172                 CD14+ Mono pbmc3k
#> 333     333    pbmc3k       3924         1589                      CD8 T pbmc3k
#> 334     334    pbmc3k       1584          698                 CD14+ Mono pbmc3k
#> 335     335    pbmc3k       1600          616                          B pbmc3k
#> 336     336    pbmc3k       5437         1414                         DC pbmc3k
#> 337     337    pbmc3k       2633          815                Naive CD4 T pbmc3k
#> 338     338    pbmc3k       2974         1045               FCGR3A+ Mono pbmc3k
#> 339     339    pbmc3k       2134          980                         NK pbmc3k
#> 340     340    pbmc3k       2176          865               Memory CD4 T pbmc3k
#> 341     341    pbmc3k       1080          526                      CD8 T pbmc3k
#> 342     342    pbmc3k       1967          761                Naive CD4 T pbmc3k
#> 343     343    pbmc3k       2187          717                Naive CD4 T pbmc3k
#> 344     344    pbmc3k       2217          860                      CD8 T pbmc3k
#> 345     345    pbmc3k       1382          602                 CD14+ Mono pbmc3k
#> 346     346    pbmc3k       1780          828                         NK pbmc3k
#> 347     347    pbmc3k       1051          475                          B pbmc3k
#> 348     348    pbmc3k       2799         1069                 CD14+ Mono pbmc3k
#> 349     349    pbmc3k       2367          774                Naive CD4 T pbmc3k
#> 350     350    pbmc3k       1267          613                Naive CD4 T pbmc3k
#> 351     351    pbmc3k       2580          909                 CD14+ Mono pbmc3k
#> 352     352    pbmc3k       2187          835               Memory CD4 T pbmc3k
#> 353     353    pbmc3k       1804          669                Naive CD4 T pbmc3k
#> 354     354    pbmc3k       2471          942                Naive CD4 T pbmc3k
#> 355     355    pbmc3k       2339          792                Naive CD4 T pbmc3k
#> 356     356    pbmc3k       1980          871                      CD8 T pbmc3k
#> 357     357    pbmc3k       3528         1043               Memory CD4 T pbmc3k
#> 358     358    pbmc3k       2048          857                      CD8 T pbmc3k
#> 359     359    pbmc3k       2222          793                Naive CD4 T pbmc3k
#> 360     360    pbmc3k       2159          821                Naive CD4 T pbmc3k
#> 361     361    pbmc3k       1869          750                          B pbmc3k
#> 362     362    pbmc3k       1009          435                 CD14+ Mono pbmc3k
#> 363     363    pbmc3k       3266         1141               Memory CD4 T pbmc3k
#> 364     364    pbmc3k       1822          779                 CD14+ Mono pbmc3k
#> 365     365    pbmc3k       1872          718                 CD14+ Mono pbmc3k
#> 366     366    pbmc3k       1236          470                Naive CD4 T pbmc3k
#> 367     367    pbmc3k       5850         1739                Naive CD4 T pbmc3k
#> 368     368    pbmc3k       2751          888                Naive CD4 T pbmc3k
#> 369     369    pbmc3k       1942          839                      CD8 T pbmc3k
#> 370     370    pbmc3k       3632         1153               FCGR3A+ Mono pbmc3k
#> 371     371    pbmc3k       3989         1029                          B pbmc3k
#> 372     372    pbmc3k       2120          912                      CD8 T pbmc3k
#> 373     373    pbmc3k       1737          872                         NK pbmc3k
#> 374     374    pbmc3k       1656          824                         NK pbmc3k
#> 375     375    pbmc3k       3183         1231                      CD8 T pbmc3k
#> 376     376    pbmc3k       4410         1310                          B pbmc3k
#> 377     377    pbmc3k       1261          574                 CD14+ Mono pbmc3k
#> 378     378    pbmc3k       1658          605                Naive CD4 T pbmc3k
#> 379     379    pbmc3k       2296          716                Naive CD4 T pbmc3k
#> 380     380    pbmc3k       1626          662                    Unknown pbmc3k
#> 381     381    pbmc3k       2821         1018                         DC pbmc3k
#> 382     382    pbmc3k       3264         1213               FCGR3A+ Mono pbmc3k
#> 383     383    pbmc3k       2501          927               Memory CD4 T pbmc3k
#> 384     384    pbmc3k       5416         1777               Memory CD4 T pbmc3k
#> 385     385    pbmc3k       1256          654                         NK pbmc3k
#> 386     386    pbmc3k       2072          718                Naive CD4 T pbmc3k
#> 387     387    pbmc3k       1655          646                          B pbmc3k
#> 388     388    pbmc3k       1994          803                          B pbmc3k
#> 389     389    pbmc3k       3623         1119                 CD14+ Mono pbmc3k
#> 390     390    pbmc3k       1644          749               Memory CD4 T pbmc3k
#> 391     391    pbmc3k        791          389               FCGR3A+ Mono pbmc3k
#> 392     392    pbmc3k       3108         1097                 CD14+ Mono pbmc3k
#> 393     393    pbmc3k       2500          910                    Unknown pbmc3k
#> 394     394    pbmc3k       1148          455                Naive CD4 T pbmc3k
#> 395     395    pbmc3k        600          267                    Unknown pbmc3k
#> 396     396    pbmc3k       2368          755                Naive CD4 T pbmc3k
#> 397     397    pbmc3k       3143         1116                 CD14+ Mono pbmc3k
#> 398     398    pbmc3k       1428          569                          B pbmc3k
#> 399     399    pbmc3k       3021          867                Naive CD4 T pbmc3k
#> 400     400    pbmc3k       1966          726                 CD14+ Mono pbmc3k
#> 401     401    pbmc3k       1879          916                         NK pbmc3k
#> 402     402    pbmc3k        980          490                          B pbmc3k
#> 403     403    pbmc3k       3002          960               Memory CD4 T pbmc3k
#> 404     404    pbmc3k       1762          624                Naive CD4 T pbmc3k
#> 405     405    pbmc3k       3602         1088               Memory CD4 T pbmc3k
#> 406     406    pbmc3k       2051          771                      CD8 T pbmc3k
#> 407     407    pbmc3k       3257          966                Naive CD4 T pbmc3k
#> 408     408    pbmc3k       1426          478                Naive CD4 T pbmc3k
#> 409     409    pbmc3k       2227          808                Naive CD4 T pbmc3k
#> 410     410    pbmc3k       1939          720                 CD14+ Mono pbmc3k
#> 411     411    pbmc3k       2590         1011                 CD14+ Mono pbmc3k
#> 412     412    pbmc3k       2995         1007               Memory CD4 T pbmc3k
#> 413     413    pbmc3k       2875         1075                      CD8 T pbmc3k
#> 414     414    pbmc3k       2190          805               Memory CD4 T pbmc3k
#> 415     415    pbmc3k       1516          671                          B pbmc3k
#> 416     416    pbmc3k       2884          948                 CD14+ Mono pbmc3k
#> 417     417    pbmc3k       2242          862               FCGR3A+ Mono pbmc3k
#> 418     418    pbmc3k       1894          765                      CD8 T pbmc3k
#> 419     419    pbmc3k       2910          962                Naive CD4 T pbmc3k
#> 420     420    pbmc3k       1302          507                          B pbmc3k
#> 421     421    pbmc3k       1339          569                          B pbmc3k
#> 422     422    pbmc3k       1972          676                Naive CD4 T pbmc3k
#> 423     423    pbmc3k       2058          766                 CD14+ Mono pbmc3k
#> 424     424    pbmc3k       3369         1035                          B pbmc3k
#> 425     425    pbmc3k       2338          884                Naive CD4 T pbmc3k
#> 426     426    pbmc3k       5226         1422                 CD14+ Mono pbmc3k
#> 427     427    pbmc3k      10762         2798                    Unknown pbmc3k
#> 428     428    pbmc3k       4469         1496               FCGR3A+ Mono pbmc3k
#> 429     429    pbmc3k       1566          587                Naive CD4 T pbmc3k
#> 430     430    pbmc3k       2529          876                Naive CD4 T pbmc3k
#> 431     431    pbmc3k       3579          923               Memory CD4 T pbmc3k
#> 432     432    pbmc3k       1943          782                      CD8 T pbmc3k
#> 433     433    pbmc3k       1634          695                          B pbmc3k
#> 434     434    pbmc3k       2258         1055                         NK pbmc3k
#> 435     435    pbmc3k       2385          782               Memory CD4 T pbmc3k
#> 436     436    pbmc3k       2358          867                          B pbmc3k
#> 437     437    pbmc3k       2393          917                      CD8 T pbmc3k
#> 438     438    pbmc3k       4073         1248                 CD14+ Mono pbmc3k
#> 439     439    pbmc3k       2985         1020                 CD14+ Mono pbmc3k
#> 440     440    pbmc3k       1839          722                          B pbmc3k
#> 441     441    pbmc3k       1498          642                          B pbmc3k
#> 442     442    pbmc3k       3874         1215               FCGR3A+ Mono pbmc3k
#> 443     443    pbmc3k       2499          929                Naive CD4 T pbmc3k
#> 444     444    pbmc3k       2199          791                 CD14+ Mono pbmc3k
#> 445     445    pbmc3k       2735          993                 CD14+ Mono pbmc3k
#> 446     446    pbmc3k       2315         1022                         NK pbmc3k
#> 447     447    pbmc3k       2432          944                Naive CD4 T pbmc3k
#> 448     448    pbmc3k       1624          599                Naive CD4 T pbmc3k
#> 449     449    pbmc3k       2620          880               Memory CD4 T pbmc3k
#> 450     450    pbmc3k       2297          975               Memory CD4 T pbmc3k
#> 451     451    pbmc3k       5149         1605                         DC pbmc3k
#> 452     452    pbmc3k       2156          756                Naive CD4 T pbmc3k
#> 453     453    pbmc3k       1726          772               Memory CD4 T pbmc3k
#> 454     454    pbmc3k       2171          681                          B pbmc3k
#> 455     455    pbmc3k       2581          992                 CD14+ Mono pbmc3k
#> 456     456    pbmc3k       2979          979               Memory CD4 T pbmc3k
#> 457     457    pbmc3k       2780         1045                 CD14+ Mono pbmc3k
#> 458     458    pbmc3k       1869          705                      CD8 T pbmc3k
#> 459     459    pbmc3k       1876          808               FCGR3A+ Mono pbmc3k
#> 460     460    pbmc3k       2616          854                Naive CD4 T pbmc3k
#> 461     461    pbmc3k       1983          819                      CD8 T pbmc3k
#> 462     462    pbmc3k       3728         1146               Memory CD4 T pbmc3k
#> 463     463    pbmc3k       2195          741                Naive CD4 T pbmc3k
#> 464     464    pbmc3k       2919          914                Naive CD4 T pbmc3k
#> 465     465    pbmc3k       3003          967               Memory CD4 T pbmc3k
#> 466     466    pbmc3k       2157          704                Naive CD4 T pbmc3k
#> 467     467    pbmc3k       4811         1393               FCGR3A+ Mono pbmc3k
#> 468     468    pbmc3k       1473          581                          B pbmc3k
#> 469     469    pbmc3k       1677          807                         NK pbmc3k
#> 470     470    pbmc3k       3137          919                Naive CD4 T pbmc3k
#> 471     471    pbmc3k       2115          803               Memory CD4 T pbmc3k
#> 472     472    pbmc3k       1588          540                Naive CD4 T pbmc3k
#> 473     473    pbmc3k       1918          887                         NK pbmc3k
#> 474     474    pbmc3k       1279          519                Naive CD4 T pbmc3k
#> 475     475    pbmc3k       2676         1090               Memory CD4 T pbmc3k
#> 476     476    pbmc3k       1767          762                Naive CD4 T pbmc3k
#> 477     477    pbmc3k       2103          698                Naive CD4 T pbmc3k
#> 478     478    pbmc3k       2266          749                Naive CD4 T pbmc3k
#> 479     479    pbmc3k       2243          770                Naive CD4 T pbmc3k
#> 480     480    pbmc3k       2423          898               Memory CD4 T pbmc3k
#> 481     481    pbmc3k       3077         1097                 CD14+ Mono pbmc3k
#> 482     482    pbmc3k       2528          757                Naive CD4 T pbmc3k
#> 483     483    pbmc3k       2673          881                Naive CD4 T pbmc3k
#> 484     484    pbmc3k       3215         1121               FCGR3A+ Mono pbmc3k
#> 485     485    pbmc3k       2319          808                Naive CD4 T pbmc3k
#> 486     486    pbmc3k       1037          445                 CD14+ Mono pbmc3k
#> 487     487    pbmc3k       5212         1703               Memory CD4 T pbmc3k
#> 488     488    pbmc3k       2278          786               Memory CD4 T pbmc3k
#> 489     489    pbmc3k       1548          638                Naive CD4 T pbmc3k
#> 490     490    pbmc3k       2258          816                Naive CD4 T pbmc3k
#> 491     491    pbmc3k       2112          888                      CD8 T pbmc3k
#> 492     492    pbmc3k       2566          763                          B pbmc3k
#> 493     493    pbmc3k       1879          805               Memory CD4 T pbmc3k
#> 494     494    pbmc3k       3842         1321               FCGR3A+ Mono pbmc3k
#> 495     495    pbmc3k       2187          941                      CD8 T pbmc3k
#> 496     496    pbmc3k       1975          807               Memory CD4 T pbmc3k
#> 497     497    pbmc3k       2644          977               Memory CD4 T pbmc3k
#> 498     498    pbmc3k       2506          886                Naive CD4 T pbmc3k
#> 499     499    pbmc3k       1977          725                Naive CD4 T pbmc3k
#> 500     500    pbmc3k       4142         1187               Memory CD4 T pbmc3k
#>     dataset_id         file_id_cellNexus_single_cell             atlas_id
#> 1       pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 2       pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 3       pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 4       pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 5       pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 6       pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 7       pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 8       pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 9       pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 10      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 11      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 12      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 13      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 14      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 15      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 16      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 17      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 18      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 19      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 20      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 21      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 22      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 23      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 24      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 25      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 26      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 27      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 28      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 29      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 30      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 31      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 32      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 33      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 34      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 35      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 36      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 37      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 38      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 39      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 40      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 41      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 42      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 43      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 44      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 45      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 46      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 47      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 48      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 49      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 50      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 51      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 52      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 53      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 54      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 55      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 56      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 57      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 58      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 59      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 60      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 61      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 62      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 63      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 64      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 65      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 66      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 67      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 68      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 69      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 70      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 71      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 72      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 73      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 74      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 75      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 76      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 77      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 78      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 79      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 80      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 81      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 82      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 83      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 84      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 85      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 86      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 87      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 88      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 89      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 90      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 91      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 92      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 93      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 94      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 95      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 96      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 97      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 98      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 99      pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 100     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 101     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 102     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 103     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 104     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 105     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 106     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 107     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 108     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 109     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 110     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 111     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 112     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 113     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 114     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 115     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 116     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 117     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 118     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 119     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 120     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 121     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 122     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 123     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 124     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 125     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 126     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 127     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 128     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 129     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 130     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 131     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 132     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 133     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 134     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 135     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 136     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 137     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 138     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 139     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 140     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 141     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 142     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 143     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 144     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 145     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 146     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 147     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 148     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 149     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 150     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 151     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 152     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 153     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 154     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 155     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 156     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 157     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 158     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 159     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 160     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 161     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 162     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 163     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 164     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 165     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 166     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 167     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 168     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 169     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 170     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 171     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 172     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 173     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 174     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 175     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 176     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 177     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 178     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 179     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 180     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 181     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 182     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 183     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 184     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 185     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 186     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 187     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 188     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 189     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 190     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 191     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 192     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 193     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 194     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 195     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 196     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 197     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 198     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 199     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 200     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 201     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 202     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 203     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 204     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 205     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 206     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 207     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 208     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 209     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 210     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 211     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 212     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 213     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 214     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 215     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 216     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 217     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 218     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 219     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 220     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 221     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 222     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 223     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 224     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 225     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 226     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 227     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 228     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 229     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 230     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 231     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 232     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 233     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 234     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 235     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 236     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 237     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 238     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 239     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 240     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 241     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 242     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 243     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 244     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 245     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 246     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 247     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 248     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 249     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 250     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 251     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 252     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 253     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 254     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 255     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 256     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 257     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 258     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 259     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 260     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 261     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 262     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 263     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 264     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 265     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 266     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 267     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 268     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 269     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 270     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 271     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 272     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 273     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 274     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 275     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 276     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 277     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 278     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 279     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 280     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 281     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 282     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 283     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 284     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 285     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 286     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 287     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 288     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 289     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 290     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 291     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 292     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 293     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 294     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 295     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 296     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 297     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 298     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 299     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 300     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 301     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 302     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 303     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 304     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 305     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 306     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 307     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 308     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 309     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 310     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 311     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 312     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 313     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 314     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 315     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 316     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 317     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 318     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 319     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 320     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 321     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 322     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 323     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 324     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 325     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 326     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 327     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 328     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 329     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 330     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 331     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 332     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 333     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 334     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 335     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 336     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 337     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 338     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 339     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 340     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 341     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 342     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 343     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 344     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 345     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 346     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 347     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 348     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 349     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 350     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 351     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 352     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 353     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 354     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 355     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 356     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 357     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 358     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 359     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 360     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 361     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 362     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 363     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 364     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 365     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 366     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 367     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 368     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 369     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 370     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 371     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 372     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 373     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 374     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 375     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 376     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 377     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 378     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 379     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 380     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 381     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 382     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 383     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 384     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 385     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 386     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 387     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 388     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 389     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 390     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 391     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 392     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 393     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 394     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 395     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 396     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 397     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 398     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 399     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 400     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 401     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 402     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 403     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 404     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 405     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 406     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 407     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 408     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 409     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 410     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 411     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 412     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 413     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 414     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 415     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 416     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 417     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 418     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 419     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 420     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 421     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 422     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 423     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 424     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 425     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 426     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 427     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 428     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 429     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 430     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 431     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 432     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 433     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 434     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 435     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 436     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 437     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 438     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 439     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 440     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 441     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 442     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 443     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 444     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 445     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 446     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 447     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 448     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 449     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 450     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 451     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 452     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 453     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 454     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 455     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 456     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 457     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 458     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 459     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 460     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 461     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 462     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 463     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 464     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 465     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 466     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 467     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 468     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 469     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 470     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 471     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 472     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 473     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 474     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 475     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 476     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 477     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 478     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 479     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 480     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 481     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 482     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 483     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 484     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 485     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 486     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 487     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 488     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 489     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 490     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 491     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 492     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 493     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 494     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 495     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 496     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 497     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 498     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 499     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
#> 500     pbmc3k 67e196a3c4e145151fc9e06c200e2f7f.h5ad cellxgene/03-10-2025
```
