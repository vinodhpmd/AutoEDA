#' Pairwise Correlation Tests
#'
#' @param data data.frame
#'
#' @export

correlation_test <- function(data){

  num <- data[,sapply(data,is.numeric),drop=FALSE]

  psych::corr.test(

    num,

    use="pairwise"

  )

}
