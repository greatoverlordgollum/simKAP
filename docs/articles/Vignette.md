# simKAP: Simulation of the Kidney Allocation Process

## Introduction

`simKAP` is an R package for simulating the kidney allocation process to
generate realistic recipient-donor pairs while accounting for **human
intervention** and **dynamic waiting list modelling**.  
This vignette walks through the implementation of this process using the
**Australian recipient waiting list**, **Australian transplantation
data**, and the **Australian kidney allocation algorithm**. Using this
worked example, you will be able to customise the allocation process
with your own functions, such as an alternative national allocation rule
(see **Customisable Allocation Process**).

## Loading Packages and Data

First, install `simKAP` if it is not already installed:

``` r

install.packages("simKAP")
```

Load `simKAP`:

``` r

library(simKAP)
```

Next, load the example data sampled from the Australian kidney
allocation database:

``` r

# data("rawdata")
# data("newdata")
recip_sample_list <- readRDS("recip_sample_list.rds")
# raw_donor_matrix$donor_rank <- rank(raw_donor_matrix[, "donor_kdri"]) / nrow(raw_donor_matrix)
```

The features required from the historical transplant data are listed
below:

| Donor Feature      | Description                                           |
|:-------------------|:------------------------------------------------------|
| donor_source       | Living donor or deceased donor (character)            |
| donor_state        | State of the donor (character)                        |
| donor_blgroup      | Blood group of the donor (character)                  |
| donor_a1           | Donor HLA-A1 value (numeric)                          |
| donor_a2           | Donor HLA-A2 value (numeric)                          |
| donor_b1           | Donor HLA-B1 value (numeric)                          |
| donor_b2           | Donor HLA-B2 value (numeric)                          |
| donor_dr1          | Donor HLA-DR1 value (numeric)                         |
| donor_dr2          | Donor HLA-DR2 value (numeric)                         |
| donor_dq1          | Donor HLA-DQ1 value (numeric)                         |
| donor_dq2          | Donor HLA-DQ2 value (numeric)                         |
| donor_height       | Height of the donor (numeric)                         |
| donor_weight       | Weight of the donor (numeric)                         |
| donor_eth_code     | Ethnicity code of the donor (numeric)                 |
| donor_eth_country  | Country of the donor (character)                      |
| donor_eth          | Ethnicity of the donor (character)                    |
| donor_diabetes     | Diabetes status of the donor (character)              |
| donor_hypertension | Hypertension status of the donor (character)          |
| donor_smoker       | Whether the donor is a smoker (character)             |
| donor_id           | ID of the donor (character)                           |
| donor_death        | Cause of death of the donor (character)               |
| donor_dcd          | Whether the donor meets extended criteria (character) |
| donor_creatinine   | Creatinine level of the donor (numeric)               |
| donor_age          | Age of the donor (numeric)                            |
| donor_sex          | Sex of the donor (character)                          |
| donor_kdri         | KDRI of the donor (numeric)                           |
| tx_date            | Donation date (Date object in R)                      |
| num_kidney         | Number of kidneys (numeric)                           |

| Recipient Feature | Description |
|:---|:---|
| recip_id | ID of the recipient (character) |
| recip_graftno | Graft number for the recipient (numeric) |
| recip_pra | PRA level of the recipient (numeric) |
| recip_blgroup | Blood group of the recipient (character) |
| recip_a1 | Recipient HLA-A1 value (numeric) |
| recip_a2 | Recipient HLA-A2 value (numeric) |
| recip_b1 | Recipient HLA-B1 value (numeric) |
| recip_b2 | Recipient HLA-B2 value (numeric) |
| recip_dr1 | Recipient HLA-DR1 value (numeric) |
| recip_dr2 | Recipient HLA-DR2 value (numeric) |
| recip_dq1 | Recipient HLA-DQ1 value (numeric) |
| recip_dq2 | Recipient HLA-DQ2 value (numeric) |
| recip_state_initial | Initial state of the recipient (character) |
| recip_state_current | Current state of the recipient (character) |
| recip_age_rrtstart | Age of the recipient when dialysis first started (numeric) |
| recip_sex | Gender of the recipient (character) |
| recip_eth_detailed | Ethnicity of the recipient (character) |
| recip_eth | Ethnicity code of the recipient (numeric) |
| recip_primrenal | Primary renal disease of the recipient (character) |
| recip_biopsy | Whether a biopsy was performed for the recipient (character) |
| recip_creatinine | Creatinine level of the recipient (numeric) |
| recip_height | Height of the recipient (numeric) |
| recip_weight | Weight of the recipient (numeric) |
| recip_smoker | Whether the recipient is a smoker (character) |
| recip_rrtstartdate | Dialysis start date (Date object in R) |
| recip_deathdate | Death date of the recipient (Date object in R) |
| recip_state | State of the recipient (character) |
| recip_age | Age of the recipient (numeric) |
| recip_waittime | Waiting time of the recipient (numeric) |
| recip_lung | Lung disease status of the recipient (character) |
| recip_coronary | Coronary disease status of the recipient (character) |
| recip_pvd | PVD status of the recipient (character) |
| recip_cvd | CVD status of the recipient (character) |
| recip_diabetes | Diabetes status of the recipient (character) |
| recip_comorb_date | Recipient comorbidities date (Date object in R) |
| recip_cancer | Cancer status of the recipient (character) |
| recip_liststartdate | Date first added to the waiting list (Date object in R) |
| recip_waitstatus | Status on the waiting list (character) |
| recip_listtime | Listing time of the recipient (numeric) |
| recip_epts | EPTS of the recipient (numeric) |
| riskscore | Risk score based on survival prediction of the recipient (numeric) |
| recip_algorithm | Original allocation algorithm of the recipient (character) |
| recip_id_original | Original ID of the recipient (character) |
| recip_original_listdate | Original date first added to the waiting list (Date object in R) |
| recip_original_rrtstartdate | Original dialysis start date (Date object in R) |
| recip_tx_date | Transplant date (Date object in R) |
| recip_birthdate | Birth date (Date object in R) |
| pra_group | PRA group (character) |
| recip_age_group | Age group (character) |

## Allocation Process under the Australian Kidney Allocation Algorithm

The simulation is orchestrated by
[`run_simulation()`](../reference/run_simulation.md), which calls the
component allocation, eligibility, selection, and waitlist functions
internally. The example below shows how to run a simulation and
configure its arguments:

``` r

result <- simKAP::run_simulation(
  recip_sample_list[[1]],
  raw_donor_matrix,
  algorithm_FUN = simKAP::allocation_national,
  eligible_FUN = simKAP::selection_default,
  matching_FUN = simKAP::dm_national_formula,
  waitlist_FUN = simKAP::dynamic_waitlist,
  state_algorithm = TRUE,
  national_algorithm_threshold = 54000000,
  state_algorithm_FUN = simKAP::australia_state_algorithm,
  state_eligible_FUN = simKAP::australia_state_selection,
  state_matching_FUN = simKAP::dm_state_formula,
  eligible_arg = list(AB_priority = TRUE),
  waitlist_arg = list(waitlist_Risk = FALSE),
  resampleN = 1,
  verbose = FALSE,
  num_donor = 800,
  num_recip = 300,
  state_balance = TRUE,
  dynamic_waitlist = TRUE,
  National_II = TRUE,
  is_parallel = FALSE,
  ncores = 10
)
saveRDS(result, "simKAP_eval.rds")
```

1.  `recip_sample_list` is a list of length 10 containing 10 recipient
    feature samples; we use the first sample as our recipient matrix:

``` r

length(recip_sample_list)
#> [1] 10
head(recip_sample_list[[1]])
#>       recip_id recip_graftno recip_pra recip_blgroup recip_a1 recip_a2 recip_b1
#> 324 P8012631_1             1         0             A        1        2        8
#> 167 P7561113_1             1         0             A       30       32        7
#> 129 P7159736_1             1         0             A        2       24       18
#> 418 P9754808_1             1         2             A        1        2        8
#> 471 P9855484_1             1         6             A        2        3        7
#> 299 P7986678_1             1         1             A       11       24       62
#>     recip_b2 recip_dr1 recip_dr2 recip_dq1 recip_dq2 recip_state_initial
#> 324       50         3         7        NA        NA                 NSW
#> 167        8         8        11         2         7                 NSW
#> 129       44         7        11         2         7                 NSW
#> 418       51         3         8        NA        NA                 NSW
#> 471       51        14        15        NA        NA                 NSW
#> 299       75        15        15        NA         5                 NSW
#>     recip_state_current recip_age_rrtstart recip_sex
#> 324                 NSW                 43         F
#> 167                 NSW                 50         M
#> 129                 NSW                 14         F
#> 418                 NSW                 24         M
#> 471                 NSW                 21         M
#> 299                 NSW                 51         F
#>                   recip_eth_detailed recip_eth
#> 324                        Caucasoid      <NA>
#> 167    Sub-Saharan African (Specify)   AFRICAN
#> 129 Oceanian - Australian Aboriginal      <NA>
#> 418                        Caucasoid      <NA>
#> 471                        Caucasoid      <NA>
#> 299      South-East Asian - Filipino      <NA>
#>                                recip_primrenal recip_biopsy recip_creatinine
#> 324            Familial GN (Including Alports)            Y              981
#> 167                        Uncertain Diagnosis            Y              944
#> 129                   Medullary Cystic Disease            N             1847
#> 418                            Other (Specify)            N              680
#> 471 Focal Sclerosing GN (Including Hyalinosis)            Y              992
#> 299             Mesangial Proliferative (Iga+)            Y              647
#>     recip_height recip_weight recip_smoker recip_rrtstartdate recip_deathdate
#> 324        166.0         78.8       Former         2009-08-31            <NA>
#> 167        169.0         81.7        Never         2014-02-07            <NA>
#> 129        146.3         35.0        Never         2016-03-18            <NA>
#> 418        187.0         62.0        Never         2004-03-09            <NA>
#> 471        166.0         44.0       Former         2000-09-14            <NA>
#> 299        150.0         47.7        Never         2010-07-24            <NA>
#>     recip_state recip_age recip_waittime recip_lung recip_coronary recip_pvd
#> 324         NSW        49           2230          N              N         N
#> 167         NSW        54           1135          N              Y         N
#> 129         NSW        15            414          N              N         N
#> 418         NSW        32           2969          N              Y         S
#> 471         NSW        29           2981          N              N         N
#> 299         NSW        56           1784          N              Y         N
#>     recip_cvd recip_diabetes recip_comorb_date recip_cancer recip_liststartdate
#> 324         S              N        2014-12-31           No          2015-09-28
#> 167         N              N        2016-12-31           No          2016-09-27
#> 129         N              N        2016-12-31           No          2016-12-06
#> 418         N              N        2011-12-31          Yes          2011-01-25
#> 471         N              N        2007-12-31           No          2006-06-28
#> 299         N              N        2014-12-31           No          2011-10-14
#>     recip_waitstatus recip_listtime  recip_epts riskscore recip_algorithm
#> 324           Active             11 1.508669665  428.1523           State
#> 167           Active            172 1.571033572  519.4296           State
#> 129           Active            151 0.001691208  584.8409           State
#> 418           Active            456 0.788597613  370.9716           State
#> 471           Active            868 0.648729266  428.3344           State
#> 299           Active           1337 1.778272034  417.9297           State
#>     recip_id_original recip_original_listdate recip_original_rrtstartdate
#> 324          P8012631              2015-09-28                  2009-08-31
#> 167          P7561113              2016-09-27                  2014-02-07
#> 129          P7159736              2016-12-06                  2016-03-18
#> 418          P9754808              2011-01-25                  2004-03-09
#> 471          P9855484              2006-06-28                  2000-09-14
#> 299          P7986678              2011-10-14                  2010-07-24
#>     recip_tx_date recip_birthdate pra_group recip_age_group
#> 324    2015-10-09      1966-10-09    [0,20)         [45,55)
#> 167    2017-03-18      1963-03-18    [0,20)         [45,55)
#> 129    2017-05-06      2002-05-06    [0,20)          [0,45)
#> 418    2012-04-25      1980-04-25    [0,20)          [0,45)
#> 471    2008-11-12      1979-11-12    [0,20)          [0,45)
#> 299    2015-06-12      1959-06-12    [0,20)         [55,65)
dim(recip_sample_list[[1]])
#> [1] 1483   49
```

2.  `raw_donor_matrix` is a donor matrix containing donor features:

``` r

print("data structure/variables goes here")
#> [1] "data structure/variables goes here"
# head(raw_donor_matrix)
# dim(raw_donor_matrix)
```

3.  `algorithm_FUN` and `state_algorithm_FUN` implement the Australian
    national and state allocation algorithms; you can substitute your
    own functions here if you want to test a custom algorithm.

4.  `eligible_FUN` lets you customise the eligible recipient pool if you
    want to apply additional restrictions on recipient eligibility.

The simulation returns a `list` of length 4 (you can inspect the saved
result below):

1.  The matched recipients and donors dataset, including all **recipient
    features**, **donor features**, and **transplant matchability
    features**.
2.  All discarded donor kidneys along with their associated donor
    features.
3.  Kidneys allocated across different donor-recipient states to achieve
    state balance.
4.  The dynamic waiting list results corresponding to each recipient in
    the matched dataset.

``` r

simKAP_eval <- readRDS("simKAP_eval.rds")
length(simKAP_eval)
#> [1] 4
dim(simKAP_eval[[1]])
#> [1] 1208   85
dim(simKAP_eval[[2]])
#> [1] 74 29
dim(simKAP_eval[[3]])
#> [1] 65 32
dim(simKAP_eval[[4]])
#> [1] 799   7
```

## Customisable Allocation Process

This example demonstrates a simulation under the `CORisk` allocation
algorithm with a threshold of `0.2`. Compared with the default
configuration above, the main changes are in `eligible_FUN`,
`matching_FUN`, `state_matching_FUN`, and `waitlist_FUN`. By using
`select_max` and setting `dynamic_waitlist = FALSE`, dynamic waiting
list updates and shared decision-making procedures are disabled. The
threshold is passed via
`eligible_arg = list(AB_priority = TRUE, threshold_number = 0.2)`.

``` r

result_new <- simKAP::run_simulation(
  recip_sample_list[[1]],
  raw_donor_matrix,
  algorithm_FUN = allocation_national,
  eligible_FUN = selection_corisk,
  matching_FUN = select_max,
  state_algorithm = TRUE,
  national_algorithm_threshold = 54000000,
  state_algorithm_FUN = australia_state_algorithm,
  state_eligible_FUN = australia_state_selection,
  state_matching_FUN = select_max,
  eligible_arg = list(AB_priority = TRUE, threshold_number = 0.2),
  resampleN = 1,
  verbose = FALSE,
  num_donor = 800,
  num_recip = 300,
  state_balance = TRUE,
  dynamic_waitlist = FALSE,
  National_II = TRUE
)
saveRDS(result_new, "us0.2full.rds")
```

This returns a `list` of length 3:

1.  The matched recipients and donors dataset, including all **recipient
    features**, **donor features**, and **transplant matchability
    features**.
2.  All discarded donor kidneys along with their associated donor
    features.
3.  Kidneys allocated across different donor-recipient states to achieve
    state balance.

``` r

us0.2 <- readRDS("us0.2full.rds")
length(us0.2)
#> [1] 3
dim(us0.2[[1]])
#> [1] 1152   84
dim(us0.2[[2]])
#> [1] 96 29
dim(us0.2[[3]])
#> [1] 91 32
```

## Session Info

``` r

sessionInfo("simKAP")
#> R version 4.5.2 (2025-10-31)
#> Platform: aarch64-apple-darwin20
#> Running under: macOS 27.2.1
#> 
#> Matrix products: default
#> BLAS:   /System/Library/Frameworks/Accelerate.framework/Versions/A/Frameworks/vecLib.framework/Versions/A/libBLAS.dylib 
#> LAPACK: /Library/Frameworks/R.framework/Versions/4.5-arm64/Resources/lib/libRlapack.dylib;  LAPACK version 3.12.1
#> 
#> locale:
#> [1] en_US.UTF-8/en_US.UTF-8/en_US.UTF-8/C/en_US.UTF-8/en_US.UTF-8
#> 
#> time zone: Australia/Sydney
#> tzcode source: internal
#> 
#> attached base packages:
#> character(0)
#> 
#> other attached packages:
#> [1] simKAP_0.1.0
#> 
#> loaded via a namespace (and not attached):
#>  [1] snow_0.4-4        digest_0.6.39     methods_4.5.2     lubridate_1.9.5  
#>  [5] codetools_0.2-20  fastmap_1.2.0     xfun_0.57         iterators_1.0.14 
#>  [9] parallel_4.5.2    knitr_1.51        htmltools_0.5.9   timechange_0.4.0 
#> [13] generics_0.1.4    rmarkdown_2.31    utils_4.5.2       cli_3.6.6        
#> [17] foreach_1.5.2     graphics_4.5.2    grDevices_4.5.2   doSNOW_1.0.20    
#> [21] stats_4.5.2       compiler_4.5.2    base_4.5.2        rstudioapi_0.18.0
#> [25] tools_4.5.2       evaluate_1.0.5    yaml_2.3.12       otel_0.2.0       
#> [29] rlang_1.2.0       jsonlite_2.0.0    datasets_4.5.2
```
