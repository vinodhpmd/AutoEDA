#' @export

print.AutoEDA <- function(x,...){

  cat("\n")
  cat("=========================================\n")
  cat("           AutoEDA Report\n")
  cat("=========================================\n\n")

  cat("Dataset Summary\n")
  print(x$Summary)

  cat("\n")
  cat("-----------------------------------------\n")

  cat("Missing Value Summary\n")
  print(x$Missing)

  cat("\n")
  cat("-----------------------------------------\n")

  cat("Numeric Summary\n")
  print(x$Numeric)

  invisible(x)

  cat("\n")
  cat("-----------------------------------------\n")
  cat("Categorical Summary\n")

  if(!is.null(x$Categorical))
    print(x$Categorical)

  cat("\n")
  cat("-------------------------------------\n")
  cat("Correlation Matrix\n\n")

  if(!is.null(x$Correlation))
    print(x$Correlation)

  cat("\n")

  cat("----------------------------------------\n")

  cat("Outlier Detection\n\n")

  if(!is.null(x$Outliers))
    print(x$Outliers)
  cat("\n")
  cat("-------------------------------------\n")
  cat("Cluster Analysis\n\n")

  if(!is.null(x$Cluster))
    print(x$Cluster)

}

