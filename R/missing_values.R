#' Missing Value Summary
#'
#' Summarizes missing values in a dataset.
#'
#' @param data A data.frame.
#'
#' @return An object of class MissingSummary.
#'
#' @export
missing_summary <- function(data){

  if(!is.data.frame(data))
    stop("Input must be a data.frame.")

  n <- nrow(data)
  p <- ncol(data)

  miss_count <- colSums(is.na(data))
  miss_percent <- round(100 * miss_count / n, 2)

  summary_tbl <- data.frame(
    Variable = names(data),
    Type = sapply(data, function(x) class(x)[1]),
    Missing = miss_count,
    Percent = miss_percent,
    Complete = n - miss_count,
    stringsAsFactors = FALSE
  )

  summary_tbl <- summary_tbl[order(-summary_tbl$Percent), ]

  result <- list(
    TotalRows = n,
    TotalColumns = p,
    TotalCells = n * p,
    TotalMissing = sum(miss_count),
    OverallPercent = round(100 * sum(miss_count)/(n*p), 2),
    VariablesWithMissing = sum(miss_count > 0),
    CompleteCases = sum(complete.cases(data)),
    VariableSummary = summary_tbl
  )

  class(result) <- "MissingSummary"

  return(result)
}
