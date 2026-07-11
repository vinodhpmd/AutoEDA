#' Correlation Analysis
#'
#' Computes correlation matrix for numeric variables.
#'
#' @param data A data.frame.
#' @param method Correlation method ("pearson","spearman","kendall")
#'
#' @return Correlation matrix.
#'
#' @export

correlation_analysis <- function(data,
                                 method="pearson"){

  if(!is.data.frame(data))
    stop("Input must be a data.frame.")

  numeric_data <- data[,sapply(data,is.numeric),drop=FALSE]

  if(ncol(numeric_data)<2)
    stop("Need at least two numeric variables.")

  cor_matrix <- stats::cor(

    numeric_data,

    use="pairwise.complete.obs",

    method=method

  )

  class(cor_matrix) <- c("CorrelationMatrix",
                         class(cor_matrix))

  cor_matrix

}
