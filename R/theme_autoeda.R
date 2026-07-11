#' AutoEDA Theme
#'
#' @export

theme_autoeda <- function(){

  ggplot2::theme_bw(base_size = 14)+

    ggplot2::theme(

      plot.title=ggplot2::element_text(
        face="bold",
        hjust=0.5
      ),

      axis.title=ggplot2::element_text(
        face="bold"
      ),

      legend.position="bottom",

      panel.grid.minor=
        ggplot2::element_blank()

    )

}
