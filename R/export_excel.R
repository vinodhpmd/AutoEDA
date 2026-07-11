#' Export Report to Excel
#'
#' @param report AutoEDAReport
#' @param file Excel file
#'
#' @export

export_excel <- function(report,
                         file="AutoEDA_Report.xlsx"){

  wb <- openxlsx::createWorkbook()

  for(n in names(report)){

    if(is.data.frame(report[[n]])){

      openxlsx::addWorksheet(wb,n)

      openxlsx::writeData(

        wb,

        n,

        report[[n]]

      )

    }

  }

  openxlsx::saveWorkbook(

    wb,

    file,

    overwrite=TRUE

  )

  message("Saved: ",file)

}
