# Waitlist Function

This is the dynamic waitlist function.

## Usage

``` r
dynamic_waitlist(
  donor_matrix,
  yearly_scale_in = NULL,
  yearly_scale_out = NULL,
  rate_in = 0.7,
  rate_out = 0.4,
  IN = FALSE,
  OUT = FALSE,
  waitlist_Risk = TRUE
)
```

## Arguments

- donor_matrix:

  A `data.frame`; this is the input donor matrix.

- yearly_scale_in:

  A numeric vector between 0 and 1; this is the input yearly scale rate.

- yearly_scale_out:

  A numeric vector between 0 and 1; this is the input yearly scale rate.

- rate_in:

  A numeric value between 0 and 1; this is the rate.

- rate_out:

  A numeric value between 0 and 1; this is the rate.

- IN:

  A boolean value (`TRUE`/`FALSE`); whether to use the user-defined
  `rate_in` or not.

- OUT:

  A boolean value (`TRUE`/`FALSE`); whether to use the user-defined
  `rate_out` or not.

- waitlist_Risk:

  A boolean value (`TRUE`/`FALSE`); whether to include waitlist risk or
  not.

## Value

A `data.frame` or matrix for all recipients on the waiting list.

## Examples

``` r
data("rawdata", package = "simKAP")
#> Warning: data set ‘rawdata’ not found

wl <- dynamic_waitlist(rawdata,
                       yearly_scale_in = NULL,
                       yearly_scale_out = NULL,
                       rate_in = 0.7,
                       IN = TRUE,
                       rate_out = 0.4,
                       waitlist_Risk = TRUE)
#> Error: object 'rawdata' not found
```
