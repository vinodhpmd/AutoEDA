#' Cluster Analysis
#'
#' Performs k-means clustering on numeric variables.
#'
#' @param data A data.frame.
#' @param centers Number of clusters.
#' @param scale Logical.
#'
#' @return ClusterResult object.
#'
#' @export

cluster_analysis <- function(data,
                             centers = 3,
                             scale = TRUE){

  if(!is.data.frame(data))
    stop("Input must be a data.frame.")

  num <- data[, sapply(data, is.numeric), drop = FALSE]

  if(ncol(num) < 2)
    stop("Need at least two numeric variables.")

  if(scale)
    num <- scale(num)

  fit <- stats::kmeans(
    num,
    centers = centers,
    nstart = 25
  )

  fit$data <- num

  class(fit) <- c("ClusterResult", class(fit))

  fit

}
