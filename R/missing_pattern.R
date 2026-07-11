#' Missing Data Pattern
#'
#' @param data data.frame
#'
#' @export
missing_pattern <- function(data){

  naniar::gg_miss_upset(data)

}
