#' Plot Categorical Variable
#'
#' @param data data.frame
#' @param variable variable name
#'
#' @export

categorical_plot <- function(data,variable){

  if(!variable %in% names(data))
    stop("Variable not found.")

  ggplot2::ggplot(

    data,

    ggplot2::aes(x=.data[[variable]])

  )+

    ggplot2::geom_bar(fill="steelblue")+

    ggplot2::theme_bw(base_size=14)+

    ggplot2::labs(

      title=variable,

      x=NULL,

      y="Frequency"

    )

}
