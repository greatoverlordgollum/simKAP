# Custom EPTS and KDRI Calculation

This function allows users to feed in variables to get their own "EPTS"
and "KDRI" scores as risk vectors.

## Usage

``` r
epts_kdri_new(
  recip_matrix,
  donor_matrix,
  historical_data,
  recip_variable_names,
  donor_variable_names
)
```

## Arguments

- recip_matrix:

  A `data.frame`; this is the input recipient matrix.

- donor_matrix:

  A `data.frame`; this is the input donor matrix.

- historical_data:

  A `data.frame`; data used to train the model. Note that it must
  contain `"binary_outcome"`, which indicates the binary response
  variable used in the training data.

- recip_variable_names:

  A character vector containing recipient variables used in the
  calculation.

- donor_variable_names:

  A character vector containing donor variables used in the calculation.

## Value

A list of length two containing `recip_epts_new` and `donor_kdri_new`.

## Examples

``` r
data("rawdata", package = "simKAP")
#> Warning: data set ‘rawdata’ not found
rawdata$donor_rank <- rank(rawdata[, "donor_kdri"]) / nrow(rawdata)
#> Error: object 'rawdata' not found

rawdata$recip_tx_date <- rawdata$tx_date
#> Error: object 'rawdata' not found
recip_variable_names <- c("recip_age", "recip_diabetes")
donor_variable_names <- c("donor_age", "donor_diabetes")
historical_data <- rawdata
#> Error: object 'rawdata' not found
historical_data$binary_outcome <- as.vector(ifelse(
  historical_data$tx_status == 0 & historical_data$tx_period > 2920, 0,
  ifelse(historical_data$tx_status == 1 & historical_data$tx_period < 5 * 365, 1, 2)
))
#> Error: object 'historical_data' not found
historical_data <- historical_data[-which(historical_data$binary_outcome == 2), ]
#> Error: object 'historical_data' not found
historical_data$binary_outcome <- as.factor(as.character(historical_data$binary_outcome))
#> Error: object 'historical_data' not found
epts_kdri_new <- epts_kdri_new(rawdata,
                               rawdata,
                               historical_data,
                               recip_variable_names,
                               donor_variable_names)
#> Error: object 'rawdata' not found
```
