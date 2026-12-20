# National Choice Selection

Shared decision-making selection function for national allocation using
probabilistic choice.

## Usage

``` r
dm_national_choice(
  recip_matrix = NULL,
  donor_matrix = NULL,
  allocation_score = NULL,
  HLA = NULL,
  graft_number = 1,
  parameter_a = 1,
  parameter_b = 1,
  parameter_c = 1,
  quality = TRUE,
  age = TRUE,
  state = TRUE,
  bloodgroup = TRUE,
  accept_prob = NULL,
  yearly_scale = rep(1, 100)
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

- parameter_a:

  An integer hyperparameter to tune.

- parameter_b:

  An integer hyperparameter to tune.

- parameter_c:

  An integer hyperparameter to tune.

- quality:

  A boolean value (`TRUE`/`FALSE`); quality measure indicator.

- age:

  A boolean value (`TRUE`/`FALSE`); age indicator.

- state:

  A boolean value (`TRUE`/`FALSE`); state indicator.

- bloodgroup:

  A boolean value (`TRUE`/`FALSE`); blood group indicator.

- accept_prob:

  A numerical value between 0 and 1; user-defined minimum acceptance
  probability, randomly sampled from this value to 1 across recipients.
  Defaults to `NULL`, which sets an acceptance rate based on HLA
  matchability.

- yearly_scale:

  A vector representing yearly scale; allows the user to define
  different acceptance rates for different years.

## Value

A `data.frame` with matched recipients.

## Examples

``` r
data("rawdata", package = "simKAP")
#> Warning: data set ‘rawdata’ not found
data("newdata", package = "simKAP")
#> Warning: data set ‘newdata’ not found
HLA_matrix <- hla_match(raw_recip_matrix_subset, raw_donor_matrix[1, ])
#> Error: object 'raw_recip_matrix_subset' not found

selected <- dm_national_choice(raw_recip_matrix_subset,
                               raw_donor_matrix[1, ],
                               allocation_score = allocation_national(raw_recip_matrix_subset, raw_donor_matrix[1, ], HLA_matrix),
                               HLA_matrix,
                               1, 1, 1, 1,
                               TRUE, TRUE, TRUE, TRUE,
                               accept_prob = NULL,
                               yearly_scale = rep(1, 100))
#> Error: object 'HLA_matrix' not found
```
