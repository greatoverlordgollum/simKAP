# National Selection Pool

This is the current Australian national recipient selection pool.

## Usage

``` r
selection_default(
  recip_matrix,
  donor_matrix,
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

selectionpool1.2 <- selection_default(rawdata,
                                      rawdata,
                                      1,
                                      bloodGroup_strict_match = TRUE,
                                      AB_priority = TRUE)
#> Error: object 'rawdata' not found
```
