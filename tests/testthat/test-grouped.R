# Grouped data frames (issue 10)

crops <- dplyr::bind_rows(list(wheat = metrica::wheat, barley = metrica::barley), 
                          .id = "crop")
crops_grouped <- dplyr::group_by(crops, crop)

set.seed(1)
folds <- data.frame(fold = rep(c("a", "b"), each = 50),
                    actual = sample(c(0, 1), 100, replace = TRUE),
                    predicted = sample(c(0, 1), 100, replace = TRUE))
folds_grouped <- dplyr::group_by(folds, fold)

# Number of warnings about groups, and the value without them
count_grouped <- function(expr) {
  n <- 0
  value <- withCallingHandlers(
    suppressWarnings(expr, classes = "metrica_undefined"), 
    metrica_grouped = function(w) { 
      n <<- n + 1
      invokeRestart("muffleWarning") })
  list(n = n, value = value)
}

# All the functions with a `data` argument
data_functions <- Filter(
  function(f) "data" %in% names(formals(getExportedValue("metrica", f))),
  getNamespaceExports("metrica"))
is_class <- function(f) "atom" %in% names(formals(getExportedValue("metrica", f))) ||
  f %in% c("accuracy", "error_rate", "balacc", "khat", "mcc", "phi_coef", "fmi", 
           "gmean", "AUC_roc", "bmi", "jindex", "deltap", "mk", "dor",
           "confusion_matrix")

test_that("every function warns once with grouped data, without changing results", {
  expect_gt(length(data_functions), 75)
  
  for (f in setdiff(data_functions, "metrics_summary")) {
    fun <- getExportedValue("metrica", f)
    args <- names(formals(fun))
    run <- function(reg, class) {
      if ("x" %in% args) { return(fun(reg, x = obs)) }
      if (!"pred" %in% args) { return(fun(reg, obs = obs)) }
      if (is_class(f)) { return(fun(class, obs = actual, pred = predicted)) }
      fun(reg, obs = obs, pred = pred) }
    
    grouped <- count_grouped(run(crops_grouped, folds_grouped))
    ungrouped <- count_grouped(run(crops, folds))
    expect_identical(grouped$n, 1, info = f)
    expect_identical(ungrouped$n, 0, info = f)
    if (!inherits(ungrouped$value, "ggplot")) {
      expect_equal(grouped$value, ungrouped$value, info = f) }
  }
})

test_that("metrics_summary and printed metrics warn once", {
  reg <- count_grouped(metrics_summary(crops_grouped, obs, pred, type = "regression"))
  expect_identical(reg$n, 1)
  expect_equal(reg$value, metrics_summary(crops, obs, pred, type = "regression"))
  
  class <- count_grouped(metrics_summary(folds_grouped, actual, predicted, 
                                         type = "classification"))
  expect_identical(class$n, 1)
  
  for (plot in list(scatter_plot, tiles_plot, density_plot)) {
    expect_identical(count_grouped(
      plot(crops_grouped, obs, pred, print_metrics = TRUE, metrics_list = "R2"))$n, 1) }
  expect_identical(count_grouped(
    confusion_matrix(folds_grouped, actual, predicted, plot = TRUE, 
                     print_metrics = TRUE))$n, 1)
})

test_that("groups are evaluated separately without the data argument", {
  single <- c(R2(barley, obs, pred)$R2, R2(wheat, obs, pred)$R2)
  expect_warning(
    by_crop <- dplyr::summarise(crops_grouped, R2 = R2(obs = obs, pred = pred)$R2), NA)
  expect_equal(by_crop$R2, single)
  
  expect_warning(
    summary <- dplyr::reframe(crops_grouped, metrics_summary(
      obs = obs, pred = pred, type = "regression", metrics_list = "R2")), NA)
  expect_equal(summary$Score, single)
  
  # The case of the issue
  expect_warning(
    whole <- crops_grouped %>% dplyr::summarise(R2 = R2(data = ., obs, pred)$R2),
    "groups are ignored")
  expect_equal(whole$R2, rep(R2(crops, obs, pred)$R2, 2))
})

test_that("there is no warning without several groups", {
  expect_warning(R2(dplyr::filter(crops_grouped, crop == "wheat"), obs, pred), NA)
  expect_warning(dplyr::group_map(crops_grouped, ~R2(data = .x, obs, pred)), NA)
  expect_warning(dplyr::group_modify(
    crops_grouped, ~MASE(data = .x, obs, pred, tidy = TRUE)), NA)
})
