# Australian State Selection Pool

Selects eligible recipients under the Australian state-level allocation
rule.

## Usage

``` r
australia_state_selection(
  recip_matrix,
  donor_matrix,
  whichdonor,
  bloodGroup_strict_match = TRUE
)
```

## Arguments

- recip_matrix:

  A `data.frame` with recipient features; this is the input recipient
  matrix.

- donor_matrix:

  A `data.frame` with donor features; this is the input donor matrix.

- whichdonor:

  A categorical donor ID; this is the incoming kidney from one donor.

- bloodGroup_strict_match:

  A boolean value (`TRUE`/`FALSE`); defines whether strict matching for
  blood group is required.

## Value

A `data.frame` representing the eligible recipient pool under the state
allocation rule.

## Examples

``` r
data("rawdata", package = "simKAP")
#> Warning: data set ‘rawdata’ not found
state_pool <- australia_state_selection(rawdata,
                                        rawdata,
                                        "D948826",
                                        bloodGroup_strict_match = TRUE)
#> Error: object 'rawdata' not found
```
