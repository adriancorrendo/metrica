# Classes missing from predictions or observations, and missing values (NA)

quiet <- function(expr) suppressWarnings(expr)

obs_4 <- c("a","a","b","b","b","c","c","c","d","d")
# Class "d" is never predicted
pred_3 <- c("a","a","b","b","c","c","c","c","c","b")

class_metrics <- c("accuracy", "error_rate", "precision", "ppv", "FDR", 
                   "recall", "TPR", "sensitivity", "hitrate", "FNR", 
                   "specificity", "selectivity", "TNR", "FPR", "balacc", 
                   "fscore", "agf", "gmean", "khat", "mcc", "phi_coef", "bmi", 
                   "jindex", "csi", "jaccardindex", "deltap", "mk", "posLr", 
                   "negLr", "npv", "FOR", "AUC_roc", "p4")

reg_metrics <- c("B0_sma", "B1_sma", "r", "R2", "R2_ss", "Xa", "CCC", "MAE", 
                 "RMAE", "MAPE", "SMAPE", "RAE", "RSE", "MBE", "PBE", "PAB", 
                 "PPB", "MSE", "RMSE", "RRMSE", "RSR", "iqRMSE", "MLA", "MLP", 
                 "RMLA", "RMLP", "SB", "SDSD", "LCS", "PLA", "PLP", "Ue", "Uc", 
                 "Ub", "NSE", "E1", "Erel", "KGE", "d", "d1", "d1r", "RAC", 
                 "AC", "lambda", "dcorr", "MIC", "RSS")

metric <- function(name, ...) {
  as.numeric(getExportedValue("metrica", name)(...)[[1]]) }

test_that("confusion matrix is square when a class is never predicted", {
  cm <- confusion_matrix(obs = obs_4, pred = pred_3)
  expect_identical(dim(cm), c(4L, 4L))
  expect_identical(rownames(cm), colnames(cm))
  expect_identical(sum(cm["d", ]), 0L)
  expect_s3_class(confusion_matrix(obs = obs_4, pred = pred_3, plot = TRUE), "ggplot")
})

test_that("scores are correct when a class is never predicted", {
  expect_equal(accuracy(obs = obs_4, pred = pred_3)$accuracy, 0.7)
  expect_equal(recall(obs = obs_4, pred = pred_3)$recall, mean(c(1, 2/3, 1, 0)))
  expect_warning(prec <- precision(obs = obs_4, pred = pred_3, atom = TRUE), 
                 "precision is undefined.*class: d")
  expect_equal(prec$precision, c(a = 1, b = 2/3, c = 3/5, d = 0))
  expect_equal(quiet(fscore(obs = obs_4, pred = pred_3, atom = TRUE))$fscore, 
               c(a = 1, b = 2/3, c = 3/4, d = 0))
})

test_that("a class that is never observed has an undefined recall", {
  expect_warning(rec <- recall(obs = pred_3, pred = obs_4, atom = TRUE), 
                 "recall is undefined.*class: d")
  expect_equal(rec$recall[["d"]], 0)
})

test_that("text and factors give the same scores", {
  for (m in class_metrics) {
    as_text <- quiet(metric(m, obs = obs_4, pred = pred_3))
    # Levels in one factor only, or a level without cases
    as_factor <- quiet(metric(m, obs = factor(obs_4), pred = factor(pred_3)))
    unused <- quiet(metric(m, obs = factor(obs_4, letters[1:5]), 
                           pred = factor(pred_3, letters[1:5])))
    expect_equal(as_factor, as_text, info = m)
    expect_equal(unused, as_text, info = m)
    expect_true(is.finite(as_text), info = m)
  }
})

test_that("completely wrong predictions are not rewarded", {
  expect_warning(acc <- accuracy(obs = c("a","b","c"), pred = c("d","e","f")), 
                 "no classes in common")
  expect_equal(acc$accuracy, 0)
  expect_equal(accuracy(obs = c("a","b","c"), pred = c("b","c","d"))$accuracy, 0)
})

test_that("two-class cases work when only one class is predicted", {
  obs <- c("n","n","p","p")
  pred <- rep("p", 4)
  expect_equal(recall(obs = obs, pred = pred)$recall, 1)
  expect_equal(precision(obs = obs, pred = pred)$precision, 0.5)
  expect_equal(specificity(obs = obs, pred = pred)$spec, 0)
  expect_equal(p4(obs = obs, pred = pred)$p4, 0)
  expect_warning(prec <- precision(obs = obs, pred = rep("n", 4)), "precision is undefined")
  expect_equal(prec$precision, 0)
  expect_warning(m <- mcc(obs = obs, pred = pred), "undefined")
  expect_equal(m$mcc, 0)
})

test_that("factors with levels in a different order are aligned", {
  obs <- factor(c("no","yes","yes","no"), levels = c("yes","no"))
  pred <- c("no","yes","yes","yes")
  expect_equal(accuracy(obs = obs, pred = pred)$accuracy, 0.75)
  expect_equal(recall(obs = obs, pred = pred, pos_level = 1)$recall, 1)
})

test_that("mcc does not overflow with large samples", {
  obs <- rep(c("n","p"), each = 50000)
  pred <- rep(c("n","p","n","p"), times = c(40000, 10000, 10000, 40000))
  expect_equal(mcc(obs = obs, pred = pred)$mcc, 0.6)
})

test_that("metrics_summary reports undefined scores only once", {
  df <- data.frame(obs = obs_4, pred = pred_3)
  messages <- character()
  res <- withCallingHandlers(
    metrics_summary(df, obs = obs, pred = pred, type = "classification"),
    warning = function(w) { 
      messages <<- c(messages, conditionMessage(w))
      invokeRestart("muffleWarning") })
  expect_equal(sum(grepl("precision is undefined", messages)), 1)
  expect_equal(res$Score[res$Metric == "accuracy"], 0.7)
})

# Missing values ----
with_na <- data.frame(measured = wheat$obs, simulated = wheat$pred)
with_na$measured[3] <- NA
with_na$simulated[c(3, 10)] <- NA
clean <- with_na[-c(3, 10), ]

test_that("regression metrics remove incomplete pairs when na.rm = TRUE", {
  for (m in reg_metrics) {
    expected <- metric(m, obs = clean$measured, pred = clean$simulated)
    expect_true(is.finite(expected), info = m)
    expect_equal(metric(m, data = with_na, obs = measured, pred = simulated), 
                 expected, info = m)
    expect_equal(metric(m, obs = with_na$measured, pred = with_na$simulated), 
                 expected, info = m)
  }
})

test_that("regression metrics are missing when na.rm = FALSE", {
  for (m in reg_metrics) {
    expect_true(is.na(metric(m, data = with_na, obs = measured, 
                             pred = simulated, na.rm = FALSE)), info = m)
  }
})

test_that("single vector metrics use na.rm", {
  expect_equal(TSS(with_na, obs = simulated), TSS(obs = clean$simulated))
  expect_equal(uSD(x = c(1, 2, NA, 3)), uSD(x = 1:3))
  expect_equal(var_u(x = c(1, 2, NA, 3)), var_u(x = 1:3))
  expect_true(is.na(uSD(x = c(1, NA), na.rm = FALSE)$uSD))
})

test_that("MASE keeps the time steps when a value is missing", {
  df <- data.frame(obs = c(1, 3, NA, 6, 10), pred = c(2, 3, 4, 6, 9))
  # Naive errors: 3-1 and 10-6. The step from 3 to 6 is not consecutive
  expect_equal(MASE(df, obs = obs, pred = pred)$MASE, mean(c(1, 0, 0, 1)) / mean(c(2, 4)))
  expect_true(is.na(MASE(df, obs = obs, pred = pred, na.rm = FALSE)$MASE))
})

test_that("classification metrics use na.rm", {
  df <- data.frame(truth = c(obs_4, "a", NA), guess = c(pred_3, NA, "b"))
  for (m in class_metrics) {
    expect_equal(quiet(metric(m, data = df, obs = truth, pred = guess)), 
                 quiet(metric(m, obs = obs_4, pred = pred_3)), info = m)
    expect_true(is.na(quiet(metric(m, data = df, obs = truth, pred = guess, 
                                   na.rm = FALSE))), info = m)
  }
  expect_false("NA" %in% rownames(confusion_matrix(df, obs = truth, pred = guess)))
  expect_true("NA" %in% rownames(confusion_matrix(df, obs = truth, pred = guess, na.rm = FALSE)))
})

test_that("metrics_summary uses na.rm", {
  all_na <- metrics_summary(with_na, obs = measured, pred = simulated, 
                            type = "regression", na.rm = FALSE)
  expect_true(all(is.na(all_na$Score)))
  expect_equal(
    metrics_summary(with_na, obs = measured, pred = simulated, type = "regression"),
    metrics_summary(clean, obs = measured, pred = simulated, type = "regression"))
})

test_that("plots remove incomplete pairs and keep the other columns", {
  with_na$site <- rep(c("A","B"), length.out = nrow(with_na))
  for (p in list(scatter_plot, tiles_plot, density_plot, bland_altman_plot)) {
    expect_no_warning(built <- ggplot2::ggplot_build(
      p(data = with_na, obs = measured, pred = simulated)))
    expect_no_warning(ggplot2::ggplot_build(
      p(obs = with_na$measured, pred = with_na$simulated)))
  }
  faceted <- scatter_plot(with_na, obs = measured, pred = simulated) + 
    ggplot2::facet_wrap(~site)
  expect_equal(nrow(ggplot2::ggplot_build(faceted)$data[[1]]), nrow(clean))
})
