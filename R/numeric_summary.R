#' Numeric Variable Summary
#'
#' Comprehensive descriptive statistics for all numeric variables.
#'
#' @param data A data.frame.
#'
#' @return An object of class NumericSummary.
#'
#' @export

numeric_summary <- function(data){

  if(!is.data.frame(data))
    stop("Input must be a data.frame.")

  num_data <- data[, sapply(data, is.numeric), drop = FALSE]

  if(ncol(num_data) == 0)
    stop("No numeric variables found.")

  result <- lapply(names(num_data), function(var){

    x <- num_data[[var]]

    x_complete <- x[!is.na(x)]

    n <- length(x_complete)

    sd_value <- stats::sd(x_complete)

    se_value <- if(n > 1) sd_value/sqrt(n) else NA

    cv_value <- if(mean(x_complete) == 0)
      NA
    else
      100 * sd_value/mean(x_complete)

    shapiro_p <-
      if(n >= 3 && n <= 5000)
        stats::shapiro.test(x_complete)$p.value
    else
      NA

    data.frame(

      Variable = var,

      N = n,

      Missing = sum(is.na(x)),

      Mean = mean(x_complete),

      Median = stats::median(x_complete),

      SD = sd_value,

      Variance = stats::var(x_complete),

      SE = se_value,

      CV = cv_value,

      Minimum = min(x_complete),

      Q1 = stats::quantile(x_complete,0.25),

      Q3 = stats::quantile(x_complete,0.75),

      Maximum = max(x_complete),

      IQR = stats::IQR(x_complete),

      Range = diff(range(x_complete)),

      Skewness = psych::skew(x_complete),

      Kurtosis = psych::kurtosi(x_complete),

      Shapiro_P = shapiro_p,

      stringsAsFactors = FALSE

    )

  })

  result <- do.call(rbind,result)

  class(result) <- c("NumericSummary","data.frame")

  result

}
