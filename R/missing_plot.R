
#' Plot Missing Values
#'
#' @param data data.frame
#'
#' @export
plot_missing <- function(data){

  if(!is.data.frame(data))
    stop("Input must be a data.frame.")

  library(ggplot2)

  miss <- data.frame(

    Variable=names(data),

    Missing=colSums(is.na(data))

  )

  ggplot(miss,
         aes(reorder(Variable,Missing),
             Missing))+

    geom_col(fill="steelblue")+

    coord_flip()+

    geom_text(aes(label=Missing),
              hjust=-0.2)+

    labs(
      title="Missing Values by Variable",
      x=NULL,
      y="Missing Count"
    )+

    theme_bw(base_size=14)

}
