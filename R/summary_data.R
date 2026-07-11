#' Dataset Summary
#'
#' Provides a quick overview of a dataset.
#'
#' @param data A data.frame.
#'
#' @return A list containing dataset information.
#'
#' @export

summary_data <- function(data){

  if(!is.data.frame(data))
    stop("Input must be a data.frame.")

  result <- list(

    Rows = nrow(data),

    Columns = ncol(data),

    NumericVariables = sum(sapply(data,is.numeric)),

    CharacterVariables = sum(sapply(data,is.character)),

    FactorVariables = sum(sapply(data,is.factor)),

    LogicalVariables = sum(sapply(data,is.logical)),

    MissingValues = sum(is.na(data)),

    DuplicateRows = sum(duplicated(data)),

    MemoryMB = round(
      as.numeric(object.size(data))/1024^2,
      2
    )

  )

  class(result) <- "SummaryData"

  result

}
