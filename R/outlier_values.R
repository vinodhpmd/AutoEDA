#' @export

outlier_values <- function(data,
                           variable){

  x <- data[[variable]]

  q1 <- quantile(x,.25,na.rm=TRUE)

  q3 <- quantile(x,.75,na.rm=TRUE)

  iqr <- q3-q1

  lower <- q1-1.5*iqr

  upper <- q3+1.5*iqr

  data[which(x<lower | x>upper),]

}
