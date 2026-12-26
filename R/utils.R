# Internal helpers shared by the metrics (not exported).

# Metrics are estimated over all the rows of `data`, so its groups are ignored.
# Inside summarise() or reframe(), `data = .` is the whole data frame, which 
# returns the same value for every group. Thus, warn if there are several groups.
# The data is returned without groups, so nested calls do not warn again.
check_groups <- function(data, advice = paste0(
  "To evaluate each group separately, leave out the `data` argument inside ",
  "`summarise()` or `reframe()`. ",
  "To evaluate all the rows together, use `dplyr::ungroup()` first.")) {
  if (!dplyr::is_grouped_df(data)) { return(data) }
  if (dplyr::n_groups(data) > 1) {
    warning(structure(
      class = c("metrica_grouped", "warning", "condition"),
      list(message = paste0("`data` is a grouped data frame, but its groups are ignored: ",
                            "all the rows are evaluated together. ", advice), 
           call = NULL))) }
  dplyr::ungroup(data)
}

# Evaluate obs and pred as vectors, in `data` if it is provided. When 
# na.rm = TRUE, pairs with a missing value in either vector are removed, so
# both vectors always keep the same rows.
eval_obs_pred <- function(data, obs, pred, na.rm = TRUE) {
  data <- check_groups(data)
  obs <- rlang::eval_tidy(rlang::enquo(obs), data = data)
  pred <- rlang::eval_tidy(rlang::enquo(pred), data = data)
  
  if (na.rm == TRUE && length(obs) == length(pred)) {
    incomplete <- is.na(obs) | is.na(pred)
    if (any(incomplete)) {
      obs <- obs[!incomplete]
      pred <- pred[!incomplete] }
  }
  
  list("obs" = obs, "pred" = pred)
}

# Same as eval_obs_pred(), for functions using a single vector.
eval_x <- function(data, x, na.rm = TRUE) {
  data <- check_groups(data)
  x <- rlang::eval_tidy(rlang::enquo(x), data = data)
  if (na.rm == TRUE && anyNA(x)) { x <- x[!is.na(x)] }
  x
}

# Remove rows with missing obs or pred for the plots. The data frame is kept
# (instead of only the vectors), so its other columns are still available for 
# adding layers or facets to the plot.
filter_obs_pred <- function(data, obs, pred, na.rm = TRUE) {
  data <- check_groups(data)
  obs <- rlang::enquo(obs)
  pred <- rlang::enquo(pred)
  all_rows <- eval_obs_pred(data, !!obs, !!pred, na.rm = FALSE)
  complete <- eval_obs_pred(data, !!obs, !!pred, na.rm = na.rm)
  
  if (length(complete$obs) < length(all_rows$obs)) {
    if (is.data.frame(data) && nrow(data) == length(all_rows$obs)) {
      data <- data[!is.na(all_rows$obs) & !is.na(all_rows$pred), , drop = FALSE] }
    # Already filtered values, valid for both columns of data and loose vectors
    obs <- complete$obs
    pred <- complete$pred
  }
  
  list("data" = data, "obs" = obs, "pred" = pred)
}

# Classes present in obs or pred, in a common order. The order of the factor 
# levels is respected. Otherwise, classes are sorted as table() does.
class_levels <- function(obs, pred) {
  if (is.factor(obs) && is.factor(pred)) {
    if (all(levels(obs) %in% levels(pred)) && 
        !all(levels(pred) %in% levels(obs))) { return(levels(pred)) }
    return(union(levels(obs), levels(pred))) }
  if (is.factor(obs)) { return(union(levels(obs), levels(factor(pred)))) }
  if (is.factor(pred)) { return(union(levels(pred), levels(factor(obs)))) }
  levels(factor(c(obs, pred)))
}

# Confusion matrix with the same classes, in the same order, in rows (pred) and
# columns (obs), so the diagonal always corresponds to the correct predictions.
class_table <- function(pred, obs, dnn = c("", ""), na.rm = TRUE) {
  # Allow combining TRUE/FALSE with 1/0
  if (is.logical(obs) && is.numeric(pred)) { obs <- as.integer(obs) }
  if (is.logical(pred) && is.numeric(obs)) { pred <- as.integer(pred) }
  
  classes <- class_levels(obs, pred)
  pred <- factor(pred, levels = classes)
  obs <- factor(obs, levels = classes)
  
  # Missing values that are not removed are shown as one more class
  if (na.rm == FALSE && (anyNA(obs) || anyNA(pred))) {
    levels(pred) <- levels(obs) <- c(classes, "NA")
    pred[is.na(pred)] <- "NA"
    obs[is.na(obs)] <- "NA" }
  
  table(pred, obs, dnn = dnn)
}

# Confusion matrix used to estimate the metrics.
square_table <- function(pred, obs, na.rm = TRUE) {
  matrix <- class_table(pred, obs)
  
  # Factor levels without cases in both obs and pred are not evaluated
  present <- rowSums(matrix) + colSums(matrix) > 0
  if (sum(present) >= 2) { matrix <- matrix[present, present] }
  
  if (sum(matrix) > 0 && !any(rowSums(matrix) > 0 & colSums(matrix) > 0)) {
    warn_undefined("Observed and predicted values have no classes in common. Please, check that both use the same labels.") }
  
  # Counts as double, to avoid integer overflow when multiplying them
  storage.mode(matrix) <- "double"
  
  # Missing values that are not removed produce missing metrics
  if (na.rm == FALSE && (anyNA(obs) || anyNA(pred))) { matrix[] <- NA_real_ }
  matrix
}

# Ratio of counts where an undefined score (zero denominator) is set to 0, 
# following Opitz and Burst (2019), with a warning.
score_ratio <- function(num, den, score) {
  ratio <- num / den
  undefined <- which(den == 0)
  if (length(undefined) > 0) {
    ratio[undefined] <- 0
    classes <- names(den)[undefined]
    warn_undefined(paste0(
      "The ", score, " is undefined (zero denominator)",
      if (!is.null(classes)) { 
        paste0(" for class: ", paste(classes, collapse = ", ")) },
      ". It was set to 0."))
  }
  ratio
}

# Warning with its own class, so metrics_summary() can report it only once.
warn_undefined <- function(message) {
  warning(structure(class = c("metrica_undefined", "warning", "condition"),
                    list(message = message, call = NULL)))
}
