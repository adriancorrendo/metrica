# Relative Model Efficiency (Erel)

It estimates the Erel model efficiency using differences to
observations.

## Usage

``` r
Erel(data = NULL, obs, pred, tidy = FALSE, na.rm = TRUE)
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

The Erel model efficiency normalizes both residuals (numerator) and
observed deviations (denominator) by observed values before squaring
them. Compared to the NSE, the Erel is suggested as more sensitive to
systematic over- or under-predictions. For the formula and more details,
see
[online-documentation](https://adriancorrendo.github.io/metrica/articles/available_metrics_regression.html)

## References

Krause et al. (2005). Comparison of different efficiency criteria for
hydrological model assessment. *Adv. Geosci. 5, 89–97.*
[doi:10.5194/adgeo-5-89-2005](https://doi.org/10.5194/adgeo-5-89-2005)

## Examples

``` r
# \donttest{
set.seed(1)
X <- rnorm(n = 100, mean = 0, sd = 10)
Y <- rnorm(n = 100, mean = 0, sd = 9)
Erel(obs = X, pred = Y)
#> $Erel
#> [1] -422.7567
#> 
# }
```
