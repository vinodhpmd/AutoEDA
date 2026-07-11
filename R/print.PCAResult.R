#' @export

print.PCAResult <- function(x,...){

  cat("\n")

  cat("==============================\n")

  cat(" Principal Component Analysis\n")

  cat("==============================\n\n")

  print(summary(unclass(x)))

}
