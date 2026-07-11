#' @export

print.CorrelationMatrix <- function(x,...){

  cat("\n")

  cat("=====================================\n")

  cat("      Correlation Matrix\n")

  cat("=====================================\n\n")

  print(round(unclass(x),3))

}
