#' Missing Value Heatmap
#'
#' @param data data.frame
#'
#' @export
missing_heatmap <- function(data){

  naniar::vis_miss(data)

}
