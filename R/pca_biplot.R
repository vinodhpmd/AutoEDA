#' PCA Biplot
#'
#' @param pca PCAResult
#'
#' @export

pca_biplot <- function(pca){

  factoextra::fviz_pca_biplot(

    pca,

    repel=TRUE,

    col.var="red",

    col.ind="black"

  )

}

#' PCA Variable Plot
#'
#' @export

pca_variable_plot <- function(pca){

  factoextra::fviz_pca_var(

    pca,

    col.var="contrib",

    gradient.cols=c(

      "blue",

      "yellow",

      "red"

    )

  )

}

#' PCA Individual Plot
#'
#' @export

pca_individual_plot <- function(pca){

  factoextra::fviz_pca_ind(

    pca,

    repel=TRUE

  )

}
