# Matthews Correlation Coefficient \| Phi Coefficient

It estimates the `mcc` for a nominal/categorical predicted-observed
dataset.

`phi_coef` estimates the Phi coefficient (equivalent to the Matthews
Correlation Coefficient `mcc`).

## Usage

``` r
mcc(data = NULL, obs, pred, pos_level = 2, tidy = FALSE, na.rm = TRUE)

phi_coef(data = NULL, obs, pred, pos_level = 2, tidy = FALSE, na.rm = TRUE)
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

The `mcc` it is also known as the phi-coefficient. It has gained
popularity within the machine learning community to summarize into a
single value the confusion matrix of a binary classification.

It is particularly useful when the number of observations belonging to
each class is uneven or imbalanced. It is characterized for being
symmetric (i.e. no class has more relevance than the other). It is
bounded between -1 and 1. The closer to 1 the better the classification
performance.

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

Chicco, D., Jurman, G. (2020) The advantages of the Matthews correlation
coefficient (MCC) over F1 score and accuracy in binary classification
evaluation. *BMC Genomics 21, 6 (2020).*
[doi:10.1186/s12864-019-6413-7](https://doi.org/10.1186/s12864-019-6413-7)

## Examples

``` r
# \donttest{
set.seed(123)
# Two-class
binomial_case <- data.frame(labels = sample(c("True","False"), 100, replace = TRUE), 
predictions = sample(c("True","False"), 100, replace = TRUE))

# Get mcc estimate for two-class case
mcc(data = binomial_case, obs = labels, pred = predictions, tidy = TRUE)
#>            mcc
#> 1 -0.008916106
# }
```
