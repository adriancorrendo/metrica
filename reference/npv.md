# Negative Predictive Value

`npv` estimates the npv (negative predictive value -NPV-) for a
nominal/categorical predicted-observed dataset.

`FOR` estimates the false omission rate, which is the complement of the
negative predictive value for a nominal/categorical predicted-observed
dataset.

## Usage

``` r
npv(
  data = NULL,
  obs,
  pred,
  atom = FALSE,
  pos_level = 2,
  tidy = FALSE,
  na.rm = TRUE
)

FOR(
  data = NULL,
  obs,
  pred,
  atom = FALSE,
  pos_level = 2,
  tidy = FALSE,
  na.rm = TRUE
)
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

  Vector with observed values (character \| factor).

- pred:

  Vector with predicted values (character \| factor).

- atom:

  Logical operator (TRUE/FALSE) to decide if the estimate is made for
  each class (atom = TRUE) or at a global level (atom = FALSE); Default
  : FALSE.

- pos_level:

  Integer, for binary cases, indicating the order (1\|2) of the level
  corresponding to the positive. Generally, the positive level is the
  second (2) since following an alpha-numeric order, the most common
  pairs are `(Negative | Positive)`, `(0 | 1)`, `(FALSE | TRUE)`.
  Default : 2.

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

The npv is a non-normalized coefficient that represents the ratio
between the correctly predicted negative cases (true negative -TN-) to
the total number of negative predictions (PN = TN + FN), for a given
class or at overall level.

For binomial cases, \\npv = \frac{TN}{PN} = \frac{TN}{TN + FN} \\

The `npv` metric is bounded between 0 and 1. The closer to 1 the better.
Values towards zero indicate low npv of predictions. It can be estimated
for each particular class or at a global level.

The false omission rate (FOR) represents the proportion of false
negatives with respect to the number of negative predictions (PN).

For binomial cases, \\FOR = 1 - npv = \frac{FN}{PN} = \frac{FN}{TN + FN}
\\

The `npv` metric is bounded between 0 and 1. The closer to 1 the better.
Values towards zero indicate low npv of predictions.

For the formula and more details, see
[online-documentation](https://adriancorrendo.github.io/metrica/articles/available_metrics_classification.html)

## Classes missing from predictions or observations

The confusion matrix always includes every class present in either the
observed or the predicted values, in the same order in rows and columns,
so it is a square (n x n) matrix over all the n classes (Opitz, 2024).
If a class is never predicted, its precision is undefined (zero
denominator), and the same occurs with the recall of a class that is
never observed. Following Opitz and Burst (2019), undefined scores are
set to 0 with a warning, and they are included in the average of the
classes. The complementary error rates (e.g. FDR = 1 - precision) are
therefore set to 1. In the related context of cross-validation, Forman
and Scholz (2010) showed that skipping the folds with an undefined
F-score, instead of using 0, biases the average upwards.

Opitz, J. (2024). A Closer Look at Classification Evaluation Metrics and
a Critical Reflection of Common Evaluation Practice. *Trans. Assoc.
Comput. Linguist. 12, 820-836.*
[doi:10.1162/tacl_a_00675](https://doi.org/10.1162/tacl_a_00675)

Opitz, J., Burst, S. (2019). Macro F1 and Macro F1. *arXiv preprint.*
[doi:10.48550/arXiv.1911.03347](https://doi.org/10.48550/arXiv.1911.03347)

Forman, G., Scholz, M. (2010). Apples-to-apples in cross-validation
studies: pitfalls in classifier performance measurement. *ACM SIGKDD
Explor. Newsl. 12(1), 49-57.*
[doi:10.1145/1882471.1882479](https://doi.org/10.1145/1882471.1882479)

## References

Wang H., Zheng H. (2013). Negative Predictive Value. *In: Dubitzky W.,
Wolkenhauer O., Cho KH., Yokota H. (eds) Encyclopedia of Systems
Biology.* \_ Springer, New York, NY.\_
[doi:10.1007/978-1-4419-9863-7_234](https://doi.org/10.1007/978-1-4419-9863-7_234)

Trevethan, R. (2017). *Sensitivity, Specificity, and Predictive Values:
Foundations, Pliabilities, and Pitfalls* \_ in Research and Practice.
Front. Public Health 5:307\_
[doi:10.3389/fpubh.2017.00307](https://doi.org/10.3389/fpubh.2017.00307)

## Examples

``` r
# \donttest{
set.seed(123)
# Two-class
binomial_case <- data.frame(labels = sample(c("True","False"), 100, 
replace = TRUE), predictions = sample(c("True","False"), 100, replace = TRUE))
# Multi-class
multinomial_case <- data.frame(labels = sample(c("Red","Blue", "Green"), 100, 
replace = TRUE), predictions = sample(c("Red","Blue", "Green"), 100, replace = TRUE))

# Get npv estimate for two-class case
npv(data = binomial_case, obs = labels, pred = predictions, tidy = TRUE)
#>         npv
#> 1 0.4259259

# Get fdr estimate for two-class case
FDR(data = binomial_case, obs = labels, pred = predictions, tidy = TRUE)
#>         FDR
#> 1 0.4347826

# Get npv estimate for each class for the multi-class case
npv(data = multinomial_case, obs = labels, pred = predictions, tidy = TRUE, atom = TRUE)
#>             npv
#> Blue  0.6521739
#> Green 0.7428571
#> Red   0.5245902

# Get npv estimate for the multi-class case at a global level
npv(data = multinomial_case, obs = labels, pred = predictions, tidy = TRUE, atom = TRUE)
#>             npv
#> Blue  0.6521739
#> Green 0.7428571
#> Red   0.5245902
# }
```
