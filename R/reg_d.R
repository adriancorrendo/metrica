#' @title Willmott's Index of Agreement (d)
#' @name d
#' @description It estimates the Willmott's index of agreement (d) for a 
#' continuous predicted-observed dataset.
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
#' @details The d index it is a normalized, dimensionless metric that tests general agreement.
#' It measures both accuracy and precision using squared residuals. It is bounded between 0 and 1. 
#' The disadvantage is that d is an asymmetric index, that is, dependent to what is orientation of
#' predicted and observed values.
#' 
#' \deqn{d = 1 - \frac{\sum{(O_i - P_i)^2}}{\sum{(|P_i - \bar{O}| + |O_i - \bar{O}|)^2}}}
#' 
#' For the formula and more details, see [online-documentation](https://adriancorrendo.github.io/metrica/articles/available_metrics_regression.html)
#' @references
#' Willmott (1981). 
#' On the validation of models. 
#' _Phys. Geogr. 2, 184–194._ \doi{10.1080/02723646.1981.10642213}
#' @examples 
#' \donttest{
#' set.seed(1)
#' X <- rnorm(n = 100, mean = 0, sd = 10)
#' Y <- rnorm(n = 100, mean = 0, sd = 9)
#' d(obs = X, pred = Y)
#' }
#' @rdname d
#' @importFrom rlang eval_tidy quo
#' @export 
d <- function(data = NULL,
              obs,
              pred,
              tidy = FALSE,
              na.rm = TRUE) {
  # Evaluate obs and pred, removing incomplete pairs if na.rm = TRUE
  values <- eval_obs_pred(data, {{obs}}, {{pred}}, na.rm)
  data <- NULL
  obs <- values$obs
  pred <- values$pred
  
  d <- rlang::eval_tidy(
    data=data,
    rlang::quo(
    1-((sum(({{obs}}-{{pred}})^2))/sum((abs({{obs}}-mean({{obs}}))+
                                  abs({{pred}}-mean({{obs}})))^2))
    )
  )
  if (tidy==TRUE){ return(as.data.frame(d)) }
  
  if (tidy==FALSE){ return(list("d" = d)) }
}

