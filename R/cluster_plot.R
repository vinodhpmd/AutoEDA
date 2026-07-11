#' Cluster Plot
#'
#' @param cluster ClusterResult
#'
#' @export

cluster_plot <- function(cluster){

  factoextra::fviz_cluster(
    cluster,
    data = cluster$data,
    ellipse.type = "convex"
  )

}
