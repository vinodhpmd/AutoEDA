#' @export

print.CategoricalSummary <- function(x,...){

  cat("\n")
  cat("=========================================\n")
  cat("     AutoEDA Categorical Summary\n")
  cat("=========================================\n")

  for(i in seq_along(x)){

    cat("\n-----------------------------------------\n")

    cat("Variable :",x[[i]]$Variable,"\n")

    cat("Levels   :",x[[i]]$Levels,"\n")

    cat("Missing  :",x[[i]]$Missing,"\n")

    cat("Mode     :",x[[i]]$Mode,"\n\n")

    print(x[[i]]$Summary,row.names=FALSE)

  }

  invisible(x)

}
