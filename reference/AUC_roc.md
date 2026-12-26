# Area Under the ROC Curve

The AUC estimates the area under the receiver operator curve (ROC) for a
nominal/categorical predicted-observed dataset, following the trapezoid
approach.

## Usage

``` r
AUC_roc(data = NULL, obs, pred, tidy = FALSE, na.rm = TRUE)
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

The AUC tests whether positives are ranked higher than negatives. It is
simply the area under the ROC curve.

This function applies to predicted classes only, not to predicted
probabilities. With predicted classes, the ROC curve has a single point
(FPR, recall). An AUC estimated from predicted probabilities would
generally be different.

The AUC_roc estimated following the trapezoid approach is equivalent to
the average between recall and specificity (Powers, 2011), which is
equivalent to the balanced accuracy (`balacc`):

\\AUC_roc = \frac{(recall - FPR + 1)}{2} = \frac{recall+specificity}{2}
= 1-\frac{FPR+FNR}{2}\\

Interpretation: the AUC is equivalent to the probability that a randomly
case from a given class (positive for binary) will have a smaller
estimated probability of belonging to another class (negative for
binary) compared to a randomly chosen member of the another class.

Values: the AUC is bounded between 0 and 1. The closer to 1 the better.
Values close to 0 indicate inaccurate predictions. An AUC = 0.5 suggests
no discrimination ability between classes; 0.7 \< AUC \< 0.8 is
considered acceptable, 0.8 \< AUC \< 0.5 is considered excellent, and
AUC \> 0.9 is outstanding (Mandrekar, 2010).

For the multiclass cases, the AUC is equivalent to the average of AUC of
each class (Hand & Till, 2001).

Finally, the AUC is directly related to the Gini-index (a.k.a. G1) since
Gini + 1 = 2\*AUC. (Hand & Till, 2001).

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

Hanley, J.A., McNeil, J.A. (2017). The meaning and use of the area under
a receiver operating characteristic (ROC) curve. \_ Radiology 143(1):
29-36\_
[doi:10.1148/radiology.143.1.7063747](https://doi.org/10.1148/radiology.143.1.7063747)

Hand, D.J., Till, R.J. (2001). A simple generalisation of the area under
the ROC curve for multiple class classification problems. \_ Machine
Learning 45: 171-186\_
[doi:10.1023/A:1010920819831](https://doi.org/10.1023/A%3A1010920819831)

Mandrekar, J.N. (2010). Receiver operating characteristic curve in
diagnostic test assessment. \_ J. Thoracic Oncology 5(9): 1315-1316\_
[doi:10.1097/JTO.0b013e3181ec173d](https://doi.org/10.1097/JTO.0b013e3181ec173d)

Powers, D.M.W. (2011). Evaluation: From Precision, Recall and F-Measure
to ROC, Informedness, Markedness & Correlation. *Journal of Machine
Learning Technologies 2(1): 37–63.*
[doi:10.48550/arXiv.2010.16061](https://doi.org/10.48550/arXiv.2010.16061)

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

# Get AUC estimate for two-class case
AUC_roc(data = binomial_case, obs = labels, pred = predictions, tidy = TRUE)
#>    AUC_roc
#> 1 0.495512

# Get AUC estimate for multi-class case
AUC_roc(data = multinomial_case, obs = labels, pred = predictions, tidy = TRUE)
#>     AUC_roc
#> 1 0.4582371
# }
```
