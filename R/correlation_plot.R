#' Correlation Heatmap
#'
#' @param data data.frame
#'
#' @export

correlation_plot <- function(data){

  num <- data[,sapply(data,is.numeric),drop=FALSE]

  M <- stats::cor(

    num,

    use="pairwise.complete.obs"

  )

  corrplot::corrplot(

    M,

    method="color",

    type="upper",

    tl.col="black",

    tl.srt=45,

    addCoef.col="black",

    number.cex=0.8

  )

}
