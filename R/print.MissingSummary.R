#' @export
print.MissingSummary <- function(x,...){

  cat("\n")
  cat("=========================================\n")
  cat("      AutoEDA Missing Value Report\n")
  cat("=========================================\n\n")

  cat(sprintf("%-28s %d\n","Rows",x$TotalRows))
  cat(sprintf("%-28s %d\n","Columns",x$TotalColumns))
  cat(sprintf("%-28s %d\n","Variables with Missing",x$VariablesWithMissing))
  cat(sprintf("%-28s %d\n","Complete Cases",x$CompleteCases))
  cat(sprintf("%-28s %d\n","Total Missing Values",x$TotalMissing))
  cat(sprintf("%-28s %.2f%%\n","Overall Missing",x$OverallPercent))

  cat("\nVariable Summary\n")
  cat("-----------------------------------------\n")

  print(x$VariableSummary,row.names=FALSE)

  invisible(x)
}
