# Duveiller's Agreement Coefficient

It estimates the agreement coefficient (lambda) suggested by Duveiller
et al. (2016) for a continuous predicted-observed dataset, following the
corrected equation (Duveiller et al., 2022).

## Usage

``` r
lambda(data = NULL, obs, pred, tidy = FALSE, na.rm = TRUE)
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

lambda measures both accuracy and precision. It is normalized,
dimensionless, bounded (0;1), and symmetric (invariant to
predicted-observed orientation). lambda is equivalent to CCC when r is
greater or equal to 0. The closer to 1 the better. Values towards zero
indicate low agreement between observations and predictions, and lambda
is 0 when predicted and observed values are negatively correlated.

\$\$\lambda = 1 -
\frac{\frac{1}{n}\sum{(O_i-P_i)^2}}{S^2_P+S^2_O+(\bar{O}-\bar{P})^2+
n^{-1}\kappa}\$\$

where \\\kappa = 0\\ if \\r \geq 0\\, otherwise \\\kappa =
2\|\sum{(O_i-\bar{O})(P_i-\bar{P})}\|\\. The term \\n^{-1}\\ multiplying
\\\kappa\\ was missing in the original publication, and it was added in
the correction. Variances are divided by n (not n-1).

For the formula and more details, see
[online-documentation](https://adriancorrendo.github.io/metrica/articles/available_metrics_regression.html)

## References

Duveiller et al. (2016). Revisiting the concept of a symmetric index of
agreement for continuous datasets. *Sci. Rep. 6, 1-14.*
[doi:10.1038/srep19401](https://doi.org/10.1038/srep19401)

Duveiller et al. (2022). Author Correction: Revisiting the concept of a
symmetric index of agreement for continuous datasets. *Sci. Rep. 12,
20138.*
[doi:10.1038/s41598-022-23771-z](https://doi.org/10.1038/s41598-022-23771-z)

## Examples

``` r
# \donttest{
set.seed(1)
X <- rnorm(n = 100, mean = 0, sd = 10)
Y <- rnorm(n = 100, mean = 0, sd = 9)
lambda(obs = X, pred = Y)
#> $lambda
#> [1] 2.220446e-16
#> 
# }
```
