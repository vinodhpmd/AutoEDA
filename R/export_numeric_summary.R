#' Export Numeric Summary
#'
#' @param x NumericSummary object
#' @param file Output csv filename
#'
#' @export

export_numeric_summary <- function(x,
                                   file="NumericSummary.csv"){

  utils::write.csv(

    x,

    file,

    row.names=FALSE

  )

  message("Saved to ",file)

}
