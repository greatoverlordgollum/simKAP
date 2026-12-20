# NSW/ACT State Allocation Algorithm

The state-level kidney allocation algorithm used in New South Wales and
the Australian Capital Territory.

## Usage

``` r
NSWACT_allocation(recip_matrix, donor_matrix, HLA)
```

## Arguments

- recip_matrix:

  A `data.frame` with recipient features; this is the input recipient
  matrix.

- donor_matrix:

  A `data.frame` with donor features; this is the input donor matrix.

- HLA:

  A matrix; this is the calculated HLA mismatching counts matrix.

## Value

A matrix containing `allo_score`, which is the allocation score for each
new pair.

## Examples

``` r
data("rawdata", package = "simKAP")
#> Warning: data set ‘rawdata’ not found

state_score <- NSWACT_allocation(rawdata, rawdata, rawdata)
#> Error: object 'rawdata' not found
```
