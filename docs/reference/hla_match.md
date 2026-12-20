# HLA Mismatch Calculation

This function calculates HLA mismatches.

## Usage

``` r
hla_match(Rmatrix, Dvector)
```

## Arguments

- Rmatrix:

  A matrix; this is the recipient matrix.

- Dvector:

  a matrix; this is the donor matrix.

## Value

A matrix of HLA mismatches.

## Examples

``` r
data("rawdata", package = "simKAP")
#> Warning: data set ‘rawdata’ not found

HLA_matrix <- hla_match(rawdata, rawdata)
#> Error: object 'rawdata' not found
```
