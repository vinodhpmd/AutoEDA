#' @export

print.ClusterResult <- function(x,...){

  cat("\n")
  cat("===================================\n")
  cat("      Cluster Analysis\n")
  cat("===================================\n\n")

  cat("Clusters :", length(unique(x$cluster)), "\n")

  cat("\nCluster Sizes\n")

  print(x$size)

  invisible(x)

}
