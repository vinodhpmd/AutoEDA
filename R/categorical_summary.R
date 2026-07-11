#' Categorical Variable Summary
#'
#' Summarizes categorical variables (factor and character).
#'
#' @param data A data.frame.
#'
#' @return An object of class CategoricalSummary.
#'
#' @export

categorical_summary <- function(data){

  if(!is.data.frame(data))
    stop("Input must be a data.frame.")

  cat_data <- data[, sapply(data, function(x)
    is.factor(x) || is.character(x)), drop = FALSE]

  if(ncol(cat_data) == 0)
    stop("No categorical variables found.")

  results <- list()

  for(v in names(cat_data)){

    x <- cat_data[[v]]

    freq <- table(x, useNA = "ifany")

    percent <- round(prop.table(freq)*100,2)

    df <- data.frame(

      Category = names(freq),

      Frequency = as.vector(freq),

      Percent = as.vector(percent),

      stringsAsFactors = FALSE

    )

    mode_value <- names(freq)[which.max(freq)]

    results[[v]] <- list(

      Variable = v,

      Levels = length(unique(x)),

      Missing = sum(is.na(x)),

      Mode = mode_value,

      Summary = df

    )

  }

  class(results) <- "CategoricalSummary"

  results

}
