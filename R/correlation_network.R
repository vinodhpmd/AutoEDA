#' Correlation Network
#'
#' @param data data.frame
#' @param cutoff correlation cutoff
#'
#' @export

correlation_network <- function(data,
                                cutoff=0.7){

  num <- data[,sapply(data,is.numeric),drop=FALSE]

  M <- stats::cor(num)

  diag(M) <- 0

  M[abs(M)<cutoff] <- 0

  igraph::graph_from_adjacency_matrix(

    M,

    mode="undirected",

    weighted=TRUE

  )

}
