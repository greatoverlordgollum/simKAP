# Blood Group Matching

The blood group matching function.

## Usage

``` r
blood_group_match(
  donor_bl,
  recipient_bl,
  strict_match = TRUE,
  AB_priority = TRUE
)
```

## Arguments

- donor_bl:

  A character value; this is the donor blood group.

- recipient_bl:

  A character value; this is the recipient blood group.

- strict_match:

  A boolean value (`TRUE`/`FALSE`); this is the strict match indicator.

- AB_priority:

  A boolean value (`TRUE`/`FALSE`); this is the AB priority indicator.

## Value

A `data.frame` with matched recipient and donor.

## Examples

``` r
data("rawdata", package = "simKAP")
#> Warning: data set ‘rawdata’ not found

blgmatch <- blood_group_match(rawdata$donor_blgroup,
                              rawdata$recip_blgroup,
                              TRUE,
                              TRUE)
#> Error: object 'rawdata' not found
```
