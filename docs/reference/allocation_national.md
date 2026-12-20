# National Allocation Algorithm (Pre-2021)

The national allocation algorithm used in Australia prior to May 2021.

## Usage

``` r
allocation_national(recip_matrix, donor_matrix, HLA)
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

allocation_score <- allocation_national(rawdata, rawdata, rawdata)
#> Error: object 'rawdata' not found
```
