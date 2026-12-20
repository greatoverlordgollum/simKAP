# State Formula Selection

Shared decision-making selection function for state allocation using
formula-based acceptance.

## Usage

``` r
dm_state_formula(
  recip_matrix = NULL,
  donor_matrix = NULL,
  allocation_score = NULL,
  HLA = NULL,
  graft_number = 1,
  parameter_state_a = 1,
  parameter_state_b = 1,
  parameter_state_c = 1,
  quality = TRUE,
  age = TRUE,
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

- parameter_state_a:

  An integer hyperparameter to tune.

- parameter_state_b:

  An integer hyperparameter to tune.

- parameter_state_c:

  An integer hyperparameter to tune.

- quality:

  A boolean value (`TRUE`/`FALSE`); quality indicator.

- age:

  A boolean value (`TRUE`/`FALSE`); age indicator.

- bloodgroup:

  A boolean value (`TRUE`/`FALSE`); blood group indicator.

- accept_prob:

  A numerical value between 0 and 1; acceptance probability.

- yearly_scale:

  A vector representing yearly scale.

## Value

A `data.frame` with matched recipients.

## Examples

``` r
data("newdata", package = "simKAP")
#> Warning: data set ‘newdata’ not found
HLA_matrix <- hla_match(raw_recip_matrix_subset, raw_donor_matrix[1, ])
#> Error: object 'raw_recip_matrix_subset' not found

selected <- dm_state_formula(raw_recip_matrix_subset,
                             raw_donor_matrix[1, ],
                             allocation_score = allocation_national(raw_recip_matrix_subset, raw_donor_matrix[1, ], HLA_matrix),
                             HLA_matrix,
                             1, 1, 1,
                             TRUE, TRUE, TRUE,
                             accept_prob = NULL,
                             yearly_scale = rep(1, 100))
#> Error: object 'raw_recip_matrix_subset' not found
```
