#' Automatic Plot
#'
#' @export

auto_plot <- function(data,
                      variable){

  x <- data[[variable]]

  if(is.numeric(x)){

    return(

      histogram_plot(

        data,

        variable

      )

    )

  }

  if(is.factor(x) || is.character(x)){

    return(

      bar_plot(

        data,

        variable

      )

    )

  }

  stop("Unsupported variable type.")

}
#' Pair Plot
#'
#' @export

pair_plot <- function(data){

  GGally::ggpairs(

    data[,sapply(data,is.numeric)]

  )

}
