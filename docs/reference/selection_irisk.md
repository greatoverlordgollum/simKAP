# Australian Threshold-Matching Selection Pool

This is the Australian recipient pool with selection based on threshold
matching.

## Usage

``` r
selection_irisk(
  recip_matrix,
  donor_matrix,
  threshold_number = 0.1,
  whichdonor,
  bloodGroup_strict_match = TRUE,
  AB_priority = TRUE
)
```

## Arguments

- recip_matrix:

  A `data.frame`; this is the input recipient matrix.

- donor_matrix:

  A `data.frame`; this is the input donor matrix.

- threshold_number:

  A numerical value between 0 and 1; this is the threshold number used
  for matching.

- whichdonor:

  A categorical donor ID; this is the incoming kidney from one donor.

- bloodGroup_strict_match:

  A boolean value (`TRUE`/`FALSE`); defines whether strict matching for
  blood group is required.

- AB_priority:

  A boolean value (`TRUE`/`FALSE`); defines whether blood group AB
  recipients can receive from other blood groups.

## Value

A `data.frame` containing eligible recipients.

## Examples

``` r
data("rawdata", package = "simKAP")
#> Warning: data set ‘rawdata’ not found
rawdata$donor_rank <- rank(rawdata[, "donor_kdri"]) / nrow(rawdata)
#> Error: object 'rawdata' not found

rawdata$recip_tx_date <- rawdata$tx_date
#> Error: object 'rawdata' not found
selectionpool1.1 <- selection_irisk(rawdata,
                                    rawdata,
                                    threshold_number = 0.1,
                                    whichdonor = 1,
                                    bloodGroup_strict_match = TRUE,
                                    AB_priority = TRUE)
#> Error: object 'rawdata' not found
```
