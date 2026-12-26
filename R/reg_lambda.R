#' @title Duveiller's Agreement Coefficient
#' @name lambda
#' @description It estimates the agreement coefficient (lambda) suggested by
#' Duveiller et al. (2016) for a continuous predicted-observed dataset, following 
#' the corrected equation (Duveiller et al., 2022).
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
#' @details lambda measures both accuracy and precision. It is normalized, dimensionless, 
#' bounded (0;1), and symmetric (invariant to predicted-observed orientation).
#' lambda is equivalent to CCC when r is greater or equal to 0. The closer to 1 the better. 
#' Values towards zero indicate low agreement between observations and predictions, and 
#' lambda is 0 when predicted and observed values are negatively correlated.
#' 
#' \deqn{\lambda = 1 - \frac{\frac{1}{n}\sum{(O_i-P_i)^2}}{S^2_P+S^2_O+(\bar{O}-\bar{P})^2+ n^{-1}\kappa}}
#' 
#' where \eqn{\kappa = 0} if \eqn{r \geq 0}, otherwise 
#' \eqn{\kappa = 2|\sum{(O_i-\bar{O})(P_i-\bar{P})}|}. The term \eqn{n^{-1}} multiplying 
#' \eqn{\kappa} was missing in the original publication, and it was added in the 
#' correction. Variances are divided by n (not n-1).
#' 
#' For the formula and more details, see [online-documentation](https://adriancorrendo.github.io/metrica/articles/available_metrics_regression.html)
#' @references 
#' Duveiller et al. (2016).
#' Revisiting the concept of a symmetric index of agreement for continuous datasets. 
#' _Sci. Rep. 6, 1-14._ \doi{10.1038/srep19401}
#' 
#' Duveiller et al. (2022).
#' Author Correction: Revisiting the concept of a symmetric index of agreement for continuous datasets. 
#' _Sci. Rep. 12, 20138._ \doi{10.1038/s41598-022-23771-z}
#' @examples 
#' \donttest{
#' set.seed(1)
#' X <- rnorm(n = 100, mean = 0, sd = 10)
#' Y <- rnorm(n = 100, mean = 0, sd = 9)
#' lambda(obs = X, pred = Y)
#' }
#' @rdname lambda
#' @importFrom rlang eval_tidy quo
#' @export 
lambda <- function(data = NULL, 
                   obs,
                   pred,
                   tidy = FALSE,
                   na.rm = TRUE) {
  # Evaluate obs and pred, removing incomplete pairs if na.rm = TRUE
  values <- eval_obs_pred(data, {{obs}}, {{pred}}, na.rm)
  data <- NULL
  obs <- values$obs
  pred <- values$pred
  
  MSE <- sum(({{obs}}-{{pred}})^2)/length({{obs}})
  MBE <- (mean({{obs}})-mean({{pred}}))
  # kappa is 0 for r >= 0, and two-times the absolute sum of cross-products for r < 0
  kappa <- 2 * max(0, -sum(({{obs}} - mean({{obs}}))*({{pred}} - mean({{pred}}))))
  
  lambda <- rlang::eval_tidy(
    data=data,
    rlang::quo( 
    1 - ( MSE /
            (sum(({{obs}} - mean({{obs}}))^2)/length({{obs}}) +
               sum(({{pred}} - mean({{pred}}))^2)/length({{pred}}) + 
               MBE^2 + kappa/length({{obs}}))) 
    )
  )
  if (tidy==TRUE){ return(as.data.frame(lambda)) }
  
  if (tidy==FALSE){ return(list("lambda" = lambda)) }
} 

