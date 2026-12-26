#' @title Refined Index of Agreement (d1r).
#' @name d1r
#' @description It estimates the refined index of agreement (d1r) following 
#' Willmott et al. (2012).
#' @param data (Optional) argument to call an existing data frame containing the data.
#' Leave it out inside `dplyr::summarise()` or `dplyr::reframe()` to evaluate each group separately.
#' @param obs Vector with observed values (numeric).
#' @param pred Vector with predicted values (numeric).
#' @param tidy Logical operator (TRUE/FALSE) to decide the type of return. TRUE 
#' returns a data.frame, FALSE returns a list; Default : FALSE.
#' @param na.rm Logic argument to remove rows with missing values 
#' (NA). Default is na.rm = TRUE.
#' @return an object of class `numeric` within a `list` (if tidy = FALSE) or within a
#' `data frame` (if tidy = TRUE).
#' @details Similar to d, and d1, the d1r index it is a normalized, dimensionless 
#' metric that tests general agreement. The difference is that d1r modifies the 
#' denominator of the formula (potential error), normalizing the mean absolute error
#' (numerator) by two-times the mean absolute deviation of observed values. 
#' 
#' Following equation 5 of Willmott et al. (2012), with c = 2:
#' 
#' \deqn{d1r = 1 - \frac{\sum{|P_i - O_i|}}{c\sum{|O_i - \bar{O}|}}, \quad \textrm{when} \quad \sum{|P_i - O_i|} \leq c\sum{|O_i - \bar{O}|}}
#' 
#' \deqn{d1r = \frac{c\sum{|O_i - \bar{O}|}}{\sum{|P_i - O_i|}} - 1, \quad \textrm{when} \quad \sum{|P_i - O_i|} > c\sum{|O_i - \bar{O}|}}
#' 
#' It is bounded between -1 and 1. The closer to 1 the better. Values near -1 can 
#' indicate poor predictions, but also that there is little variability in the 
#' observed values, so they should be interpreted with caution. 
#' 
#' The disadvantage is that d1r is an asymmetric index, that is, dependent to the 
#' orientation of predicted and observed values.
#' For the formula and more details, see [online-documentation](https://adriancorrendo.github.io/metrica/articles/available_metrics_regression.html)
#' @references
#' Willmott et al. (2012). 
#' A refined index of model performance. 
#' _Int. J. Climatol. 32, 2088–2094._ \doi{10.1002/joc.2419}
#' @examples 
#' \donttest{
#' set.seed(1)
#' X <- rnorm(n = 100, mean = 0, sd = 10)
#' Y <- rnorm(n = 100, mean = 0, sd = 9)
#' d1r(obs = X, pred = Y)
#' }
#' @rdname d1r
#' @importFrom rlang eval_tidy quo
#' @export 
d1r <- function(data = NULL,
                obs,
                pred,
                tidy = FALSE,
                na.rm = TRUE) {
  # Evaluate obs and pred, removing incomplete pairs if na.rm = TRUE
  values <- eval_obs_pred(data, {{obs}}, {{pred}}, na.rm)
  data <- NULL
  obs <- values$obs
  pred <- values$pred
  
  # Sum of absolute errors
  abs_error <- rlang::eval_tidy(
    data=data,
    rlang::quo(sum(abs({{obs}} - {{pred}}))) )
  
  # Potential error: c = 2 times the sum of absolute deviations of observations
  pot_error <- rlang::eval_tidy(
    data=data,
    rlang::quo(2 * sum(abs({{obs}} - mean({{obs}})))) )
  
  # Willmott et al. (2012), equation 5
  d1r <- 1 - abs_error / pot_error
  if (isTRUE(abs_error > pot_error)) { d1r <- pot_error / abs_error - 1 }
  
  if (tidy==TRUE){ return(as.data.frame(d1r)) }
  
  if (tidy==FALSE){ return(list("d1r" = d1r)) }
}

