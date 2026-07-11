#' Plot Outliers
#'
#' @param data data.frame
#'
#' @export

plot_outliers <- function(data){

  num <- data[,sapply(data,is.numeric),drop=FALSE]

  long <- tidyr::pivot_longer(

    num,

    cols=dplyr::everything(),

    names_to="Variable",

    values_to="Value"

  )

  ggplot2::ggplot(

    long,

    ggplot2::aes(

      Variable,

      Value

    )

  )+

    ggplot2::geom_boxplot(

      fill="skyblue"

    )+

    ggplot2::theme_bw(

      base_size=14

    )+

    ggplot2::coord_flip()

}
