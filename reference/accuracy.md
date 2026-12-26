# Accuracy

It estimates the accuracy for a nominal/categorical predicted-observed
dataset.

## Usage

``` r
accuracy(data = NULL, obs, pred, tidy = FALSE, na.rm = TRUE)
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

- tidy:

  Logical operator (TRUE/FALSE) to decide the type of return. TRUE
  returns a data.frame, FALSE returns a list (default).

- na.rm:

  Logic argument to remove rows with missing values (NA). Default is
  na.rm = TRUE.

## Value

an object of class `numeric` within a `list` (if tidy = FALSE) or within
a `data frame` (if tidy = TRUE).

## Details

Accuracy is the simplest and most popular classification metric in
literature. It refers to a measure of the degree to which the
predictions of a model matches the reality being modeled. The
classification accuracy is calculated as the ratio between the number of
correctly classified objects with respect to the total number of cases.

It is bounded between 0 and 1. The closer to 1 the better. Values
towards zero indicate low accuracy of predictions. It can be also
expressed as percentage if multiplied by 100. It is estimated at a
global level (not at the class level).

Accuracy presents limitations to address classification quality under
unbalanced classes, and it is not able to distinguish among
misclassification distributions. For those cases, it is advised to apply
other metrics such as balanced accuracy (baccu), F-score (fscore),
Matthews Correlation Coefficient (mcc), or Cohen's Kappa Coefficient
(cohen_kappa).

Accuracy is directly related to the error_rate, since accuracy = 1 –
error_rate.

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

Sammut & Webb (2017). Accuracy. *In: Sammut C., Webb G.I. (eds)
Encyclopedia of Machine Learning and Data Mining.* *Springer, Boston,
MA.*
[doi:10.1007/978-1-4899-7687-1_3](https://doi.org/10.1007/978-1-4899-7687-1_3)

## See also

[`balacc`](https://adriancorrendo.github.io/metrica/reference/balacc.md)
[`fscore`](https://adriancorrendo.github.io/metrica/reference/fscore.md)
[`mcc`](https://adriancorrendo.github.io/metrica/reference/mcc.md)
[`khat`](https://adriancorrendo.github.io/metrica/reference/khat.md)

## Examples

``` r
# \donttest{
set.seed(123)
# Two-class
binomial_case <- data.frame(labels = sample(c("True","False"), 100, 
replace = TRUE), predictions = sample(c("True","False"), 100, replace = TRUE))
# Multi-class
multinomial_case <- data.frame(labels = sample(c("Red","Blue", "Green"), 100, 
replace = TRUE), predictions = sample(c("Red","Blue", "Green"), 100, replace = TRUE) )

# Get accuracy estimate for two-class case
accuracy(data = binomial_case, obs = labels, pred = predictions, tidy = TRUE)
#>   accuracy
#> 1     0.49

# Get accuracy estimate for multi-class case
accuracy(data = multinomial_case, obs = labels, pred = predictions, tidy = TRUE)
#>   accuracy
#> 1     0.29
# }
```
