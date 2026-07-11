#' Hierarchical Clustering
#'
#' @param data data.frame
#'
#' @export

cluster_dendrogram <- function(data){

  num <- data[, sapply(data, is.numeric), drop = FALSE]

  num <- scale(num)

  hc <- stats::hclust(
    stats::dist(num)
  )

  plot(
    hc,
    main = "Hierarchical Clustering"
  )

}
