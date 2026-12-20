# Flexible US-Inspired Co-Risk Selection Pool

This is a recipient selection pool inspired by the United States with
flexible calculations of EPTS and KDRI.

## Usage

``` r
selection_corisk_flexible(
  recip_matrix,
  donor_matrix,
  threshold_number = 0.1,
  whichdonor,
  bloodGroup_strict_match = TRUE,
  AB_priority = TRUE,
  recip_variable_names,
  donor_variable_names,
  historical_data
)
```

## Arguments

- recip_matrix:

  A `data.frame`; this is the input recipient matrix.

- donor_matrix:

  A `data.frame`; this is the input donor matrix.

- threshold_number:

  A numerical value between 0 and 1; this is the threshold number used
  for matching.

- whichdonor:

  A categorical donor ID; this is the incoming kidney from one donor.

- bloodGroup_strict_match:

  A boolean value (`TRUE`/`FALSE`); defines whether strict matching for
  blood group is required.

- AB_priority:

  A boolean value (`TRUE`/`FALSE`); defines whether blood group AB
  recipients can receive from other blood groups.

- recip_variable_names:

  A character vector containing recipient variables used in the
  calculation.

- donor_variable_names:

  A character vector containing donor variables used in the calculation.

- historical_data:

  A `data.frame`; data used to train the model. Note that it must
  contain `"binary_outcome"`, which indicates the binary response
  variable used in the training data.

## Value

A `data.frame` containing eligible recipients.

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

selectionpool2.2 <- selection_corisk_flexible(rawdata,
                                              rawdata,
                                              threshold_number = 0.1,
                                              whichdonor = 1,
                                              bloodGroup_strict_match = TRUE,
                                              AB_priority = TRUE,
                                              recip_variable_names,
                                              donor_variable_names,
                                              historical_data)
#> Error: object 'rawdata' not found
```
