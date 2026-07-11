#' Histogram
#'
#' @export

histogram_plot <- function(data,
                           variable){

  ggplot2::ggplot(

    data,

    ggplot2::aes(

      x=.data[[variable]]

    )

  )+

    ggplot2::geom_histogram(

      bins=30,

      fill="steelblue",

      color="white"

    )+

    ggplot2::labs(

      title=paste("Histogram of",variable),

      x=variable,

      y="Frequency"

    )+

    theme_autoeda()

}


#' Density Plot
#'
#' @export

density_plot <- function(data,
                         variable){

  ggplot2::ggplot(

    data,

    ggplot2::aes(

      x=.data[[variable]]

    )

  )+

    ggplot2::geom_density(

      fill="skyblue",

      alpha=.5

    )+

    ggplot2::labs(

      title=paste("Density Plot of",variable)

    )+

    theme_autoeda()

}

#' Box Plot
#'
#' @export

box_plot <- function(data,
                     variable){

  ggplot2::ggplot(

    data,

    ggplot2::aes(

      y=.data[[variable]]

    )

  )+

    ggplot2::geom_boxplot(

      fill="orange"

    )+

    ggplot2::labs(

      title=paste("Box Plot of",variable)

    )+

    theme_autoeda()

}

#' Bar Plot
#'
#' @export

bar_plot <- function(data,
                     variable){

  ggplot2::ggplot(

    data,

    ggplot2::aes(

      x=.data[[variable]]

    )

  )+

    ggplot2::geom_bar(

      fill="steelblue"

    )+

    ggplot2::labs(

      title=variable,

      x=NULL,

      y="Count"

    )+

    theme_autoeda()

}

#' Scatter Plot
#'
#' @export

scatter_plot <- function(data,
                         x,
                         y){

  ggplot2::ggplot(

    data,

    ggplot2::aes(

      x=.data[[x]],

      y=.data[[y]]

    )

  )+

    ggplot2::geom_point(

      size=3,

      alpha=.7

    )+

    ggplot2::geom_smooth(

      method="lm",

      se=FALSE,

      color="red"

    )+

    theme_autoeda()

}
