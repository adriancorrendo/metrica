# Coefficient of determination based on sums of squares (R2_ss).

It estimates the traditional R2, based on sums of squares, for a
continuous predicted-observed dataset.

## Usage

``` r
R2_ss(data = NULL, obs, pred, tidy = FALSE, na.rm = TRUE)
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
  na.rm = TRUE. If FALSE, any missing value returns NA.

## Value

an object of class `numeric` within a `list` (if tidy = FALSE) or within
a `data frame` (if tidy = TRUE).

## Details

The R2_ss is one minus the ratio between the residual sum of squares and
the total sum of squares of the observations: \$\$R2\_{ss} = 1 -
\frac{\sum{(O_i - P_i)^2}}{\sum{(O_i - \bar{O})^2}}\$\$ It goes from
-infinity to 1. The closer to 1 the better the prediction performance. A
value of 0 means that predictions are as good as using the mean of the
observations, and negative values mean that they are worse than that.

Unlike
[`R2()`](https://adriancorrendo.github.io/metrica/reference/R2.md),
which is the squared Pearson's correlation (bounded between 0 and 1) and
only measures precision, the R2_ss also penalizes lack of accuracy
(additive or proportional bias). Both are equal when predictions are the
fitted values of a least-squares linear regression with intercept,
evaluated on its own training data.

The R2_ss is mathematically equivalent to the Nash-Sutcliffe model
efficiency (see
[`NSE()`](https://adriancorrendo.github.io/metrica/reference/NSE.md)),
and equal to 1 -
[`RSE()`](https://adriancorrendo.github.io/metrica/reference/RSE.md).
Reporting more than one of them does not add information. For the
formula and more details, see
[online-documentation](https://adriancorrendo.github.io/metrica/articles/available_metrics_regression.html)

## References

Alexander et al. (2015). Beware of R2: Simple, unambiguous assessment of
the prediction accuracy of QSAR and QSPR models. *J. Chem. Inf. Model.
55(7), 1316-1322.*
[doi:10.1021/acs.jcim.5b00206](https://doi.org/10.1021/acs.jcim.5b00206)

## See also

[`R2()`](https://adriancorrendo.github.io/metrica/reference/R2.md),
[`NSE()`](https://adriancorrendo.github.io/metrica/reference/NSE.md),
[`RSE()`](https://adriancorrendo.github.io/metrica/reference/RSE.md)

## Examples

``` r
# \donttest{
set.seed(1)
X <- rnorm(n = 100, mean = 0, sd = 10)
Y <- X + rnorm(n = 100, mean = 0, sd = 3)
R2_ss(obs = X, pred = Y)
#> $R2_ss
#> [1] 0.8974817
#> 

# A constant bias reduces R2_ss, but it does not affect R2
R2_ss(obs = X, pred = Y + 10)
#> $R2_ss
#> [1] -0.3261591
#> 
R2(obs = X, pred = Y + 10)
#> $R2
#> [1] 0.9070934
#> 
# }
```
