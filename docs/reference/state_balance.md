# State Balance Function

This function calculates the number of kidneys allocated to another
state.

## Usage

``` r
state_balance(SimResults, recip_matrix = NULL, donor_matrix = NULL)
```

## Arguments

- SimResults:

  A `data.frame`; this is the current simulation results.

- recip_matrix:

  A `data.frame`; this is the recipient matrix.

- donor_matrix:

  A `data.frame`; this is the donor vector or single-row matrix.

## Value

A vector containing all kidneys allocated to another state.

## Examples

``` r
data("rawdata", package = "simKAP")
#> Warning: data set ‘rawdata’ not found
data("newdata", package = "simKAP")
#> Warning: data set ‘newdata’ not found

state_balance <- state_balance(rawdata, raw_recip_matrix_subset, raw_donor_matrix[1, ])
#> Error: object 'rawdata' not found
```
