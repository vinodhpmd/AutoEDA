#' @export

print.NumericSummary <- function(x,...){

  cat("\n")

  cat("=========================================\n")

  cat("     AutoEDA Numeric Summary\n")

  cat("=========================================\n\n")

  print.data.frame(

    x,

    row.names = FALSE,

    digits = 3

  )

  invisible(x)

}
