# State Top-Matches Selection

Shared decision-making selection function for state allocation selecting
from top matches.

## Usage

``` r
dm_state_top(
  recip_matrix = NULL,
  donor_matrix = NULL,
  allocation_score = NULL,
  HLA = NULL,
  graft_number = 1,
  parameter_state_a = 1,
  parameter_state_b = 1,
  bloodgroup = 1.5,
  age = 1.5,
  top_state_matches = 15,
  parameter_state = 10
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

- bloodgroup:

  A boolean value (`TRUE`/`FALSE`); blood group indicator.

- age:

  A boolean value (`TRUE`/`FALSE`); age indicator.

- top_state_matches:

  An integer; top match parameter.

- parameter_state:

  An integer; state parameter.

## Value

A `data.frame` with matched recipients.

## Examples

``` r
data("newdata", package = "simKAP")
#> Warning: data set ‘newdata’ not found
HLA_matrix <- hla_match(raw_recip_matrix_subset, raw_donor_matrix[1, ])
#> Error: object 'raw_recip_matrix_subset' not found

selected <- dm_state_top(raw_recip_matrix_subset,
                         raw_donor_matrix[1, ],
                         allocation_score = allocation_national(raw_recip_matrix_subset, raw_donor_matrix[1, ], HLA_matrix),
                         HLA_matrix,
                         1, 1, 1.5, 1.5, 15, 10)
#> Error: object 'raw_recip_matrix_subset' not found
```
