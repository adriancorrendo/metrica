# F-score

It estimates the F-score for a nominal/categorical predicted-observed
dataset.

## Usage

``` r
fscore(
  data = NULL,
  obs,
  pred,
  B = 1,
  pos_level = 2,
  atom = FALSE,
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

- B:

  Numeric value indicating the weight (a.k.a. B or beta) to be applied
  to the relationship between recall and precision. B \< 1 weights more
  precision than recall. B \> 1 gives B times more importance to recall
  than precision. Default: 1.

- pos_level:

  Integer, for binary cases, indicating the order (1\|2) of the level
  corresponding to the positive. Generally, the positive level is the
  second (2) since following an alpha-numeric order, the most common
  pairs are `(Negative | Positive)`, `(0 | 1)`, `(FALSE | TRUE)`.
  Default : 2.

- atom:

  Logical operator (TRUE/FALSE) to decide if the estimate is made for
  each class (atom = TRUE) or at a global level (atom = FALSE); Default
  : FALSE. When dataset is "binomial" atom does not apply.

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

The F-score (or F-measure) it is a more robust metric than the classic
accuracy, especially when the number of cases for each class is uneven.
It represents the harmonic mean of precision and recall. Thus, to
achieve high values of F-score it is necessary to have both high
precision and high recall.

The universal version of F-score employs a coefficient B, by which we
can tune the precision-recall ratio. Values of B \> 1 give more weight
to recall, and B \< 1 give more weight to precision.

For binomial/binary cases, fscore = TP / (TP + 0.5\*(FP + FN))

The generalized formula applied to multiclass cases is:

\\fscore = \frac{(1 + B ^ 2) \* (precision \* recall)} {((B ^ 2 \*
precision) + recall)} \\

It is bounded between 0 and 1. The closer to 1 the better. Values
towards zero indicate low performance. For the formula and more details,
see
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

Goutte, C., Gaussier, E. (2005). A Probabilistic Interpretation of
Precision, Recall and F-Score, with Implication for Evaluation. *In:
D.E. Losada and J.M. Fernandez-Luna (Eds.): ECIR 2005* *. Advances in
Information Retrieval LNCS 3408, pp. 345–359, 2.* *Springer-Verlag
Berlin Heidelberg.*
[doi:10.1007/978-3-540-31865-1_25](https://doi.org/10.1007/978-3-540-31865-1_25)

## Examples

``` r
# \donttest{
set.seed(123)
# Two-class
binomial_case <- data.frame(labels = sample(c("True","False"), 100, replace = TRUE), 
predictions = sample(c("True","False"), 100, replace = TRUE))
# Multi-class
multinomial_case <- data.frame(labels = sample(c("Red","Blue", "Green"), 100, replace = TRUE),
predictions = sample(c("Red","Blue", "Green"), 100, replace = TRUE)    )

# Get F-score estimate for two-class case
fscore(data = binomial_case, obs = labels, pred = predictions, tidy = TRUE)
#>      fscore
#> 1 0.5048544

# Get F-score estimate for each class for the multi-class case
fscore(data = multinomial_case, obs = labels, pred = predictions, tidy = TRUE)
#> Warning: For multiclass cases, the fscore should be estimated at a class level. Please, consider using `atom = TRUE`
#>      fscore
#> 1 0.2787609

# Get F-score estimate for the multi-class case at a global level
fscore(data = multinomial_case, obs = labels, pred = predictions, tidy = TRUE)
#> Warning: For multiclass cases, the fscore should be estimated at a class level. Please, consider using `atom = TRUE`
#>      fscore
#> 1 0.2787609
# }
```
