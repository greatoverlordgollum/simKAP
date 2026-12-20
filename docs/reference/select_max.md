# Selection Function

This is the maximum selection function.

## Usage

``` r
select_max(
  recip_matrix = NULL,
  donor_matrix = NULL,
  allocation_score,
  HLA = NULL,
  graft_number = 1
)
```

## Arguments

- recip_matrix:

  A `data.frame` with recipient features; this is the input recipient
  matrix.

- donor_matrix:

  A `data.frame` with donor features; this is the input donor matrix.

- allocation_score:

  A vector; this is the score for each pair.

- HLA:

  A matrix; this is the calculated HLA mismatching counts matrix.

- graft_number:

  A numerical value; this is the graft number.

## Value

A matrix containing `allo_score`, which is the allocation score for each
new pair.

## Examples

``` r
data("rawdata", package = "simKAP")
#> Warning: data set ‘rawdata’ not found
selected <- select_max(allocation_score = allocation_national(rawdata, rawdata, rawdata),
                       graft_number = 1)
#> Error: object 'rawdata' not found
```
