#' Outlier Summary
#'
#' Summarize outliers using the IQR method.
#'
#' @param data A data.frame.
#' @param method "IQR","ZScore","MAD"
#'
#' @return A data.frame.
#'
#' @export

outlier_summary <- function(data,
                            method="IQR",
                            threshold=3){

  if(!is.data.frame(data))
    stop("Input must be a data.frame.")

  num <- data[,sapply(data,is.numeric),drop=FALSE]

  res <- lapply(names(num),function(v){

    x <- num[[v]]

    if(method=="IQR"){

      q1 <- quantile(x,.25,na.rm=TRUE)
      q3 <- quantile(x,.75,na.rm=TRUE)

      iqr <- q3-q1

      lower <- q1-1.5*iqr
      upper <- q3+1.5*iqr

      out <- sum(x<lower | x>upper,na.rm=TRUE)

    }

    if(method=="ZScore"){

      z <- scale(x)

      out <- sum(abs(z)>threshold,na.rm=TRUE)

    }

    if(method=="MAD"){

      score <- abs(x-median(x,na.rm=TRUE))/
        mad(x,na.rm=TRUE)

      out <- sum(score>threshold,na.rm=TRUE)

    }

    data.frame(

      Variable=v,

      Method=method,

      Outliers=out,

      Percent=round(100*out/sum(!is.na(x)),2)

    )

  })

  out <- do.call(rbind,res)

  class(out) <- c("OutlierSummary","data.frame")

  out

}




