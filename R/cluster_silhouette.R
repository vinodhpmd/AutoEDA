#' Silhouette Plot
#'
#' @param data data.frame
#'
#' @export

cluster_silhouette <- function(data){

  num <- data[, sapply(data, is.numeric), drop = FALSE]

  num <- scale(num)

  factoextra::fviz_nbclust(
    num,
    stats::kmeans,
    method = "silhouette"
  )

}
