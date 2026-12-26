# Symmetric Mean Absolute Percentage Error (SMAPE).

It estimates the SMAPE for a continuous predicted-observed dataset.

## Usage

``` r
SMAPE(data = NULL, obs, pred, tidy = FALSE, na.rm = TRUE)
```

## Arguments

- data:

  (Optional) argument to call an existing data frame containing the
  data. Leave it out inside
  [`dplyr::summarise()`](https://dplyr.tidyverse.org/reference/summarise.html)
  or
  [`dplyr::reframe()`](https://dplyr.tidyverse.org/reference/reframe.html)
  to evaluate each group separately.

- obs:

  Vector with observed values (numeric).

- pred:

  Vector with predicted values (numeric).

- tidy:

  Logical operator (TRUE/FALSE) to decide the type of return. TRUE
  returns a data.frame, FALSE returns a list; Default : FALSE.

- na.rm:

  Logic argument to remove rows with missing values (NA). Default is
  na.rm = TRUE.

## Value

an object of class `numeric` within a `list` (if tidy = FALSE) or within
a `data frame` (if tidy = TRUE).

## Details

The SMAPE (%) is a normalized, dimensionless, and bounded (0% to 200%).
It is a modification of the MAPE where the denominator is half of the
sum of absolute differences between observations and predictions. This
modification solves the problem of MAPE of producing negative or
undefined values. For the formula and more details, see
[online-documentation](https://adriancorrendo.github.io/metrica/articles/available_metrics_regression.html)

## References

Makridakis (1993). Accuracy measures: theoretical and practical
concerns. *Int. J. Forecast. 9, 527-529.*
[doi:10.1016/0169-2070(93)90079-3](https://doi.org/10.1016/0169-2070%2893%2990079-3)

## Examples

``` r
# \donttest{
set.seed(1)
X <- rnorm(n = 100, mean = 0, sd = 10)
Y <- X + rnorm(n=100, mean = 0, sd = 3)
SMAPE(obs = X, pred = Y)
#> $SMAPE
#> [1] 55.4614
#> 
# }
```
