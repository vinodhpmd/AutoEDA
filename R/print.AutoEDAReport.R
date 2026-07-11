#' @export

print.AutoEDAReport <- function(x,...){

  cat("\n")

  cat("========================================\n")

  cat("        AutoEDA Report\n")

  cat("========================================\n\n")

  cat("Modules Completed\n\n")

  for(i in names(x)){

    cat("✓",i,"\n")

  }

}
