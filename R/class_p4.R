#' @title P4-metric  
#' @name p4
#' @description It estimates the P4-metric for a nominal/categorical predicted-observed dataset.
#' @param data (Optional) argument to call an existing data frame containing the data.
#' Leave it out inside `dplyr::summarise()` or `dplyr::reframe()` to evaluate each group separately.
#' @param obs Vector with observed values (character | factor).
#' @param pred Vector with predicted values (character | factor).
#' @param pos_level Integer, for binary cases, indicating the order (1|2) of the level 
#' corresponding to the positive. Generally, the positive level is the second (2)
#' since following an alpha-numeric order, the most common pairs are 
#' `(Negative | Positive)`, `(0 | 1)`, `(FALSE | TRUE)`. Default : 2.
#' @param atom Logical operator (TRUE/FALSE) to decide if the estimate is made for 
#' each class (atom = TRUE) or at a global level (atom = FALSE); Default : FALSE.
#' When dataset is "binomial" atom does not apply. 
#' @param tidy Logical operator (TRUE/FALSE) to decide the type of return. TRUE 
#' returns a data.frame, FALSE returns a list; Default : FALSE.
#' @param na.rm Logic argument to remove rows with missing values 
#' (NA). Default is na.rm = TRUE.
#' @return an object of class `numeric` within a `list` (if tidy = FALSE) or within a
#' `data frame` (if tidy = TRUE).
#' @details The P4-metric it is a metric designed for binary classifiers. It is estimated from
#' precision, recall, specificity, and npv (negative predictive value). 
#' The P4 it was designed to address criticism against the F-score, so it may be perceived as
#' its extension.
#' 
#' For binomial/binary cases, 
#' 
#' \eqn{p4  =  \frac{(4 x TP x TN)} {(4 x TP x TN + (TP + TN) x (FP + FN))} }
#' 
#' Or:
#' 
#' \eqn{p4 = \frac{4} {\frac{1}{precision} + \frac{1}{recall} + \frac{1}{specificity} + \frac{1}{npv} } }
#' 
#' For multinomial cases, a P4 value is first estimated for each class following a 
#' one-vs-rest approach (the class of interest as the positive, all the others as the negative).
#' These are the values returned with `atom = TRUE`. With `atom = FALSE`, the K class-level 
#' values are summarized with their harmonic mean, as proposed by Seredin and Kopylov (2024):
#' 
#' \eqn{p4 = \frac{K} {\sum_{k=1}^{K} \frac{1}{p4_k} } }
#' 
#' All classes have the same weight regardless of their size, and the result is
#' equal to 0 if at least one of the classes is never correctly predicted. With only two classes, 
#' it is equivalent to the binary P4. Classes with neither observed nor predicted
#' cases (i.e. unused factor levels) are not considered.
#' 
#' The P4 metric is bounded between 0 and 1. 
#' The closer to 1 the better, which will require precision, recall, specificity and npv being close to 1.
#' Values towards zero indicate low performance, which could be the product of only one of the four conditional probabilities being close to 0. 
#' 
#' 
#' For the formula and more details, see 
#' [online-documentation](https://adriancorrendo.github.io/metrica/articles/available_metrics_classification.html)
#' @inheritSection confusion_matrix Classes missing from predictions or observations
#' @references
#' Sitarz, M. (2023).
#' Extending F1 metric, probabilistic approach. 
#' _Adv. Artif. Intell. Mach. Learn., 3 (2):1025-1038._\doi{10.54364/AAIML.2023.1161}
#' 
#' Seredin, O.S., Kopylov, A.V. (2024).
#' Harmonic Averaging in Classifier Quality Assessment.
#' _Pattern Recognit. Image Anal. 34:1160-1171._ \doi{10.1134/S1054661824701220}
#' 
#' @examples 
#' \donttest{
#' set.seed(123)
#' # Two-class
#' binomial_case <- data.frame(labels = sample(c("True","False"), 100, replace = TRUE), 
#' predictions = sample(c("True","False"), 100, replace = TRUE))
#' # Multi-class
#' multinomial_case <- data.frame(labels = sample(c("Red","Blue", "Green"), 100, replace = TRUE),
#' predictions = sample(c("Red","Blue", "Green"), 100, replace = TRUE)    )
#' 
#' # Get P4-metric estimate for two-class case
#' p4(data = binomial_case, obs = labels, pred = predictions, tidy = TRUE)
#' 
#' # Get P4-metric estimate for each class for the multi-class case
#' p4(data = multinomial_case, obs = labels, pred = predictions, atom = TRUE, tidy = TRUE)
#' 
#' # Get P4-metric estimate for the multi-class case at a global level
#' p4(data = multinomial_case, obs = labels, pred = predictions, tidy = TRUE)
#' }
#' @rdname p4
#' @importFrom rlang eval_tidy quo enquo
#' @export 
p4 <- function(data=NULL, obs, pred,
               pos_level = 2,
               tidy = FALSE, na.rm = TRUE,
               atom = FALSE){
  
  matrix <- rlang::eval_tidy(
    data = check_groups(data),
    rlang::quo(square_table({{pred}}, {{obs}}, na.rm = na.rm) ) )
  
  # Classes present in either predictions or observations
  classes <- union(rownames(matrix), colnames(matrix))
  
  # If binomial
  if (nrow(matrix) == 2 & length(classes) == 2){
    
    if (pos_level == 1){ 
      TP <- matrix[[1]]
      TN <- matrix[[4]]
      TPFP <- matrix[[1]] + matrix[[3]]
      TPFN <- matrix[[1]] + matrix[[2]]
      FP <- TPFP - TP
      FN <- matrix[[2]]
      TNFP <- matrix[[4]] + matrix[[3]]
      }
    
    if (pos_level == 2){ 
      TP <- matrix[[4]]
      TN <- matrix[[1]]
      TPFP <- matrix[[4]] + matrix[[2]]
      TPFN <- matrix[[4]] + matrix[[3]]
      FP <- TPFP - TP
      FN <- matrix[[3]]
      TNFP <- matrix[[1]] + matrix[[2]]
      
      }
    
    rec <- TP/ (TPFN) 
    prec <- TP/ (TPFP)
    spec <- TN / TNFP 
    
    # Formula
    p4 <- (4 * TN * TP) / (4 * TN * TP + (TP + TN)*(FP + FN))
    
  }
  
  # If multinomial
  if (length(classes) > 2) {
    
    # Square matrix, so classes missing in predictions or observations are kept
    # and the diagonal always matches the same class
    full <- matrix(0, nrow = length(classes), ncol = length(classes),
                   dimnames = list(classes, classes))
    full[rownames(matrix), colnames(matrix)] <- matrix
    
    # Calculations (one-vs-rest)
    TP <- diag(full)
    FP <- rowSums(full) - TP
    FN <- colSums(full) - TP
    TN <- sum(full) - (TP + FP + FN)
    
    # P4 by class
    p4 <- (4 * TN * TP) / (4 * TN * TP + (TP + TN)*(FP + FN))
    # A class with cases but without any hit (TP = TN = 0) is a 0, not a 0/0
    p4[TP == 0 & (FP + FN) > 0] <- 0
    # Unused factor levels are not evaluated
    unused <- which(TP + FP + FN == 0)
    if (length(unused) > 0) { p4 <- p4[-unused] }
    
    # Global estimate: harmonic mean of the classes
    if (atom == FALSE) { 
      p4 <- length(p4) / sum(1 / p4) 
      }
    
  }
  
  if (tidy==TRUE){
    return(as.data.frame(p4)) }
  
  if (tidy==FALSE){
    return(list("p4" = p4)) }
}

