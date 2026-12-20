# Australian State Allocation Algorithm (Pre-2021)

Dispatches to the current Australian state-level kidney allocation
algorithm for the specified state.

## Usage

``` r
australia_state_algorithm(recip_matrix, donor_matrix, HLA, state = NULL)
```

## Arguments

- recip_matrix:

  A `data.frame` with recipient features; this is the input recipient
  matrix.

- donor_matrix:

  A `data.frame` with donor features; this is the input donor matrix.

- HLA:

  A matrix; this is the calculated HLA mismatching counts matrix.

- state:

  A character value representing the state name; specifies which state
  algorithm to run.

## Value

A matrix containing `allo_score`, which is the allocation score for each
new pair.

## Examples

``` r
data("rawdata", package = "simKAP")
#> Warning: data set ‘rawdata’ not found

state_score <- australia_state_algorithm(rawdata, rawdata, rawdata, "NSW")
#> Error: object 'rawdata' not found
```
