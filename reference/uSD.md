# Uncorrected Standard Deviation

It estimates the (uSD) of observed or predicted values.

## Usage

``` r
uSD(data = NULL, x, tidy = FALSE, na.rm = TRUE)
```

## Arguments

- data:

  (Optional) argument to call an existing data frame containing the
  data. Leave it out inside
  [`dplyr::summarise()`](https://dplyr.tidyverse.org/reference/summarise.html)
  or
  [`dplyr::reframe()`](https://dplyr.tidyverse.org/reference/reframe.html)
  to evaluate each group separately.

- x:

  Vector with numeric observed or predicted values.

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

The uSD is the sample, uncorrected standard deviation. The square root
of the mean of sum of squared differences between vector values with
respect to their mean. It is uncorrected because it is divided by the
sample size (n), not n-1. For the formula and more details, see
[online-documentation](https://adriancorrendo.github.io/metrica/articles/available_metrics_regression.html)

## Examples

``` r
# \donttest{
set.seed(1)
X <- rnorm(n = 100, mean = 0, sd = 10)
uSD(x = X)
#> $uSD
#> [1] 8.936971
#> 
# }
```
