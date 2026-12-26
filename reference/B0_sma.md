# Intercept of standardized major axis regression (SMA).

It calculates the intercept (B0) for the bivariate linear relationship
between predicted and observed values following the SMA regression.

## Usage

``` r
B0_sma(data = NULL, obs, pred, orientation = "PO", tidy = FALSE, na.rm = TRUE)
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

- orientation:

  Argument of class `string` specifying the axis orientation, PO for
  predicted vs observed, and OP for observed vs predicted. Default is
  orientation = "PO".

- tidy:

  Logical operator (TRUE/FALSE) to decide the type of return. TRUE
  returns a data.frame, FALSE returns a list; Default : FALSE.

- na.rm:

  Logic argument to remove rows with missing values (NA). Default is
  na_rm = TRUE.

## Value

an object of class `numeric` within a `list` (if tidy = FALSE) or within
a `data frame` (if tidy = TRUE).

## Details

SMA is a symmetric linear regression (invariant results/interpretation
to axis orientation) recommended to describe the bivariate scatter
instead of OLS regression (classic linear model, which results vary with
the axis orientation). For the formula and more details, see
[online-documentation](https://adriancorrendo.github.io/metrica/articles/available_metrics_regression.html)

## References

Warton et al. (2006). Bivariate line-fitting methods for allometry.
*Biol. Rev. Camb. Philos. Soc. 81, 259–291.*
[doi:10.1017/S1464793106007007](https://doi.org/10.1017/S1464793106007007)

## Examples

``` r
# \donttest{
set.seed(1)
X <- rnorm(n = 100, mean = 0, sd = 10)
Y <- rnorm(n = 100, mean = 0, sd = 9)
B0_sma(obs = X, pred = Y)
#> $B0
#> [1] -1.385373
#> 
# }
```
