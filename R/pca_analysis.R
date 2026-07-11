#' Principal Component Analysis
#'
#' Performs PCA on numeric variables.
#'
#' @param data A data.frame.
#' @param scale Logical. Scale variables?
#'
#' @return PCAResult object.
#'
#' @export

pca_analysis <- function(data,
                         scale = TRUE){

  if(!is.data.frame(data))
    stop("Input must be a data.frame.")

  num <- data[,sapply(data,is.numeric),drop=FALSE]

  if(ncol(num)<2)
    stop("Need at least two numeric variables.")

  model <- stats::prcomp(

    num,

    center=TRUE,

    scale.=scale

  )

  class(model) <- c("PCAResult",class(model))

  model

}
