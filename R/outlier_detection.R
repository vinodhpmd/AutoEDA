#' Detect Outliers
#'
#' Detects outliers in numeric variables using the IQR method.
#'
#' @param data A data.frame.
#' @param method "IQR", "ZScore", or "MAD"
#' @param threshold Threshold for Z-score or MAD
#'
#' @return An object of class OutlierSummary.
#'
#' @export

outlier_detection <- function(data,
                              method = "IQR",
                              threshold = 3){

  if(!is.data.frame(data))
    stop("Input must be a data.frame.")

  num_data <- data[, sapply(data, is.numeric), drop = FALSE]

  if(ncol(num_data) == 0)
    stop("No numeric variables found.")

  results <- list()

  for(v in names(num_data)){

    x <- num_data[[v]]

    if(method=="IQR"){

      Q1 <- stats::quantile(x,0.25,na.rm=TRUE)
      Q3 <- stats::quantile(x,0.75,na.rm=TRUE)

      IQRv <- Q3-Q1

      lower <- Q1-1.5*IQRv
      upper <- Q3+1.5*IQRv

      idx <- which(x<lower | x>upper)

    }

    if(method=="ZScore"){

      z <- scale(x)

      idx <- which(abs(z)>threshold)

    }

    if(method=="MAD"){

      med <- stats::median(x,na.rm=TRUE)

      madv <- stats::mad(x,na.rm=TRUE)

      score <- abs(x-med)/madv

      idx <- which(score>threshold)

    }

    ## No outliers
    if(length(idx)==0){

      results[[v]] <- data.frame(

        Variable=character(0),

        Row=integer(0),

        Value=numeric(0)

      )

    }else{

      results[[v]] <- data.frame(

        Variable=rep(v,length(idx)),

        Row=idx,

        Value=x[idx]

      )

    }

  }

  out <- do.call(rbind, results)

  rownames(out) <- NULL

  class(out) <- c("OutlierSummary","data.frame")

  out

}
