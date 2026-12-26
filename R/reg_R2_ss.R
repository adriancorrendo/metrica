#' @title Coefficient of determination based on sums of squares (R2_ss).
#' @name R2_ss
#' @description It estimates the traditional R2, based on sums of squares, for a 
#' continuous predicted-observed dataset.
#' @param data (Optional) argument to call an existing data frame containing the data.
#' Leave it out inside `dplyr::summarise()` or `dplyr::reframe()` to evaluate each group separately.
#' @param obs Vector with observed values (numeric).
#' @param pred Vector with predicted values (numeric).
#' @param tidy Logical operator (TRUE/FALSE) to decide the type of return. TRUE 
#' returns a data.frame, FALSE returns a list; Default : FALSE.
#' @param na.rm Logic argument to remove rows with missing values 
#' (NA). Default is na.rm = TRUE. If FALSE, any missing value returns NA.
#' @return an object of class `numeric` within a `list` (if tidy = FALSE) or within a
#' `data frame` (if tidy = TRUE).
#' @details The R2_ss is one minus the ratio between the residual sum of squares 
#' and the total sum of squares of the observations: 
#' \deqn{R2_{ss} = 1 - \frac{\sum{(O_i - P_i)^2}}{\sum{(O_i - \bar{O})^2}}}
#' It goes from -infinity to 1. The closer to 1 the better the prediction performance. 
#' A value of 0 means that predictions are as good as using the mean of the observations, 
#' and negative values mean that they are worse than that.
#' 
#' Unlike [R2()], which is the squared Pearson's correlation (bounded between 0 and 1) and 
#' only measures precision, the R2_ss also penalizes lack of accuracy (additive or 
#' proportional bias). Both are equal when predictions are the fitted values of a 
#' least-squares linear regression with intercept, evaluated on its own training data.
#' 
#' The R2_ss is mathematically equivalent to the Nash-Sutcliffe model efficiency 
#' (see [NSE()]), and equal to 1 - [RSE()]. Reporting more than one of them does not add
#' information.
#' For the formula and more details, see [online-documentation](https://adriancorrendo.github.io/metrica/articles/available_metrics_regression.html)
#' @references 
#' Alexander et al. (2015). 
#' Beware of R2: Simple, unambiguous assessment of the prediction accuracy of QSAR and QSPR models.
#' _J. Chem. Inf. Model. 55(7), 1316-1322._ \doi{10.1021/acs.jcim.5b00206}
#' @seealso [R2()], [NSE()], [RSE()]
#' @examples 
#' \donttest{
#' set.seed(1)
#' X <- rnorm(n = 100, mean = 0, sd = 10)
#' Y <- X + rnorm(n = 100, mean = 0, sd = 3)
#' R2_ss(obs = X, pred = Y)
#' 
#' # A constant bias reduces R2_ss, but it does not affect R2
#' R2_ss(obs = X, pred = Y + 10)
#' R2(obs = X, pred = Y + 10)
#' }
#' @rdname R2_ss
#' @importFrom rlang eval_tidy quo
#' @export 
R2_ss <- function(data=NULL,
                  obs,
                  pred,
                  tidy = FALSE,
                  na.rm = TRUE){
  
  data <- check_groups(data)
  obs_values <- rlang::eval_tidy(data = data, rlang::quo({{obs}}))
  pred_values <- rlang::eval_tidy(data = data, rlang::quo({{pred}}))
  
  # Remove incomplete pairs, so both sums of squares use the same rows
  if (na.rm==TRUE){
    complete <- !is.na(obs_values) & !is.na(pred_values)
    obs_values <- obs_values[complete]
    pred_values <- pred_values[complete]
  }
  
  RSS <- sum((obs_values - pred_values)^2)
  TSS <- sum((obs_values - mean(obs_values))^2)
  
  R2_ss <- 1 - (RSS / TSS)
  
  if (tidy==TRUE){ return(as.data.frame(R2_ss)) }
  
  if (tidy==FALSE){ return(list("R2_ss" = R2_ss)) }
  
}
