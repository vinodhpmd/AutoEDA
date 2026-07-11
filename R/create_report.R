#' Create AutoEDA Report
#'
#' @param data data.frame
#'
#' @return AutoEDAReport
#'
#' @export

create_report <- function(data){

  report <- list(

    Summary = summary_data(data),

    Missing = missing_summary(data),

    Numeric = numeric_summary(data),

    Categorical = tryCatch(
      categorical_summary(data),
      error = function(e) NULL
    ),

    Correlation = tryCatch(
      correlation_analysis(data),
      error = function(e) NULL
    ),

    Outliers = tryCatch(
      outlier_summary(data),
      error = function(e) NULL
    ),

    PCA = tryCatch(
      pca_analysis(data),
      error = function(e) NULL
    ),

    Cluster = tryCatch(
      cluster_analysis(data),
      error = function(e) NULL
    )

  )

  class(report) <- "AutoEDAReport"

  report

}
