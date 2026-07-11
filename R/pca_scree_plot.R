#' Scree Plot
#'
#' @param pca PCAResult
#'
#' @export

pca_scree_plot <- function(pca){

  var <- pca$sdev^2

  var <- 100*var/sum(var)

  df <- data.frame(

    PC=paste0("PC",1:length(var)),

    Variance=var

  )

  ggplot2::ggplot(

    df,

    ggplot2::aes(

      PC,

      Variance

    )

  )+

    ggplot2::geom_col(

      fill="steelblue"

    )+

    ggplot2::geom_line(

      ggplot2::aes(group=1)

    )+

    ggplot2::geom_point(

      size=3

    )+

    ggplot2::labs(

      title="Scree Plot",

      y="% Variance Explained",

      x=NULL

    )+

    theme_autoeda()

}
