# Proportion Mapping Function

This function changes the score to percentage ranking.

## Usage

``` r
linMap(x, from, to)
```

## Arguments

- x:

  A numeric vector; this is the input score vector.

- from:

  A numerical value; this is the lower bound.

- to:

  A numerical value; this is the upper bound.

## Value

A numeric vector with percentage ranking scores.

## Examples

``` r
data("rawdata", package = "simKAP")
#> Warning: data set ‘rawdata’ not found

new_score <- linMap(rawdata$recip_epts, 1, 100)
#> Error: object 'rawdata' not found
```
