#' @export

print.OutlierSummary <- function(x,...){

  cat("\n")

  cat("==============================\n")

  cat(" Outlier Summary\n")

  cat("==============================\n\n")

  print.data.frame(x,row.names=FALSE)

}
