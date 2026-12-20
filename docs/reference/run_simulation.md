# Simulation Function

This is the main simulation runner, orchestrating donor and recipient
matrices, the allocation algorithm, the waitlisting function, and shared
decision making to simulate the acceptance of offers.

## Usage

``` r
run_simulation(
  recip_matrix,
  donor_matrix,
  algorithm_FUN,
  eligible_FUN,
  matching_FUN,
  waitlist_FUN,
  national_algorithm_threshold = 5.4e+07,
  state_algorithm = TRUE,
  state_algorithm_FUN = NULL,
  state_eligible_FUN = NULL,
  state_matching_FUN = NULL,
  resampleN = 20,
  num_donor = 800,
  num_recip = 300,
  is_parallel = FALSE,
  ncores = 2,
  verbose = TRUE,
  waitlist_arg = list(waitlist_Risk = TRUE, rate_in = 0.7, rate_out = 0.4,
    yearly_scale_in = c(sort(1 + rexp(length(tx_date_ranges), 1/0.1))), yearly_scale_out
    = c(sort(runif(length(tx_date_ranges), 0.3, 1), decreasing = TRUE))),
  eligible_arg = list(AB_priority = TRUE),
  state_eligible_arg = list(),
  matching_arg = list(),
  state_matching_arg = list(),
  state_balance = TRUE,
  dynamic_waitlist = TRUE,
  National_II = TRUE
)
```

## Arguments

- recip_matrix:

  A matrix; it lists all recipients.

- donor_matrix:

  A matrix; it lists all donors.

- algorithm_FUN:

  A function; it selects the allocation algorithm to be used in the
  current simulation run.

- eligible_FUN:

  A function; this is the eligible recipient pool function.

- matching_FUN:

  A function; this is the selection function.

- waitlist_FUN:

  A function; this is the waiting list function.

- national_algorithm_threshold:

  An integer value; this is the number of points at which allocation
  switches between the national system and state-level matching.

- state_algorithm:

  A boolean value (`TRUE`/`FALSE`); it governs whether the state-based
  algorithms are used in the simulation or not.

- state_algorithm_FUN:

  A function; this refers to the state algorithm functions.

- state_eligible_FUN:

  A function; this indicates if an individual is eligible for
  state-based allocation.

- state_matching_FUN:

  A function; this is the state matching function.

- resampleN:

  An integer value; this is the number of simulation results.

- num_donor:

  An integer value; this is the number of donors to be used in the
  simulation run.

- num_recip:

  An integer value; this is the number of recipients to be used in the
  simulation run.

- is_parallel:

  A boolean value (`TRUE`/`FALSE`); this controls if simKAP runs on a
  single CPU core or in parallel across multiple CPU cores.

- ncores:

  An integer value; this is the number of cores simKAP will run across
  if in parallel mode.

- verbose:

  A boolean value (`TRUE`/`FALSE`); this indicates whether simKAP runs
  in verbose mode or not.

- waitlist_arg:

  A list; this passes arguments for the waitlist function.

- eligible_arg:

  A list; this passes arguments for the eligible pool at the national
  level.

- state_eligible_arg:

  A list; this passes arguments for the eligible pool at the state
  level.

- matching_arg:

  A list; this passes arguments for the matching functions at the
  national level.

- state_matching_arg:

  A list; this passes arguments for the matching functions at the state
  level.

- state_balance:

  A boolean value (`TRUE`/`FALSE`); this indicates whether the state
  balance mechanism is used.

- dynamic_waitlist:

  A boolean value (`TRUE`/`FALSE`); it determines if the dynamic wait
  list is used.

- National_II:

  A boolean value (`TRUE`/`FALSE`); this indicates if the round 2
  national algorithm is used.

## Value

A list with 2 objects, a `data.frame` with matched recipient and donor
features, and if there are any, another `data.frame` with the discarded
kidneys.

## Examples

``` r
data("newdata", package = "simKAP")
#> Warning: data set ‘newdata’ not found


simulation_result <- run_simulation(raw_recip_matrix_subset,
                                  raw_donor_matrix,
                                  algorithm_FUN = allocation_national,
                                  eligible_FUN = selection_default,
                                  matching_FUN = dm_national_formula,
                                  waitlist_FUN = dynamic_waitlist,
                                  state_algorithm = TRUE,
                                  national_algorithm_threshold = 54000000,
                                  state_algorithm_FUN = australia_state_algorithm,
                                  state_eligible_FUN = australia_state_selection,
                                  state_matching_FUN = dm_state_formula,
                                  eligible_arg = list(AB_priority = TRUE),
                                  resampleN = 1,
                                  waitlist_arg = list(waitlist_Risk = TRUE, rate_in = 0.70, rate_out = 0.40),
                                  verbose = FALSE,
                                  num_donor = 800,
                                  num_recip = 300,
                                  state_balance = TRUE,
                                  dynamic_waitlist = TRUE,
                                  National_II = TRUE)
#> Error: object 'raw_donor_matrix' not found
```
