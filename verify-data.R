# Read-only checks: no notebook execution, regressions, or dataset writes.
suppressPackageStartupMessages({
  library(readxl)
  library(dplyr)
  library(tidyr)
  library(ggplot2)
})

main_files <- file.path("Econ326_Data", c(
  "national_M2025_dl.xlsx", "AIOE_DataAppendix (2).xlsx",
  "db_27_0_excel/Skills.xlsx", "2010_to_2019_Crosswalk (2).xlsx",
  "oesm19nat/national_M2019_dl.xlsx", "CPIAUCNS.csv"
))
stopifnot(all(file.exists(main_files)))

# Match the notebook's sheet and header selections exactly.
bls <- read_excel(main_files[1])
ai <- read_excel(main_files[2], sheet = "Appendix A")
skills <- read_excel(main_files[3])
crosswalk <- read_excel(main_files[4], skip = 3)
historical <- read_excel(main_files[5])
cpi <- read.csv(main_files[6])
stopifnot(
  all(c("AREA", "NAICS", "OWN_CODE", "O_GROUP", "OCC_CODE", "A_MEAN", "TOT_EMP") %in% names(bls)),
  all(c("SOC Code", "AIOE") %in% names(ai)),
  all(c("Scale ID", "Element Name", "O*NET-SOC Code", "Data Value") %in% names(skills)),
  all(c("O*NET-SOC 2010 Code", "O*NET-SOC 2019 Code") %in% names(crosswalk)),
  all(c("area", "naics", "own_code", "o_group", "occ_code", "a_mean", "tot_emp") %in% names(historical)),
  all(c("observation_date", "CPIAUCNS") %in% names(cpi))
)
cpi_dates <- c("2019-05-01", "2025-05-01")
selected <- cpi[cpi$observation_date %in% cpi_dates, ]
stopifnot(nrow(selected) == 2, is.numeric(selected$CPIAUCNS),
          all(is.finite(selected$CPIAUCNS) & selected$CPIAUCNS > 0))
cat("All six notebook inputs loaded with the expected columns.\n")

# Also load project worksheets and CSVs without scanning local environments.
excel_files <- list.files("Econ326_Data", pattern = "\\.xlsx$", recursive = TRUE, full.names = TRUE)
sheet_count <- 0L
for (path in excel_files) {
  for (sheet in excel_sheets(path)) {
    tab <- suppressMessages(suppressWarnings(read_excel(path, sheet = sheet)))
    cat(sprintf("OK: %s [%s]: %d rows, %d columns\n", path, sheet, nrow(tab), ncol(tab)))
    sheet_count <- sheet_count + 1L
  }
}
csv_files <- c(
  list.files(".", pattern = "\\.csv$", full.names = TRUE),
  list.files("Econ326_Data", pattern = "\\.csv$", recursive = TRUE, full.names = TRUE)
)
for (path in csv_files) {
  tab <- read.csv(path, check.names = FALSE)
  cat(sprintf("OK: %s: %d rows, %d columns\n", path, nrow(tab), ncol(tab)))
}
cat(sprintf("PASS: %d Excel workbooks (%d sheets) and %d CSV files loaded.\n",
            length(excel_files), sheet_count, length(csv_files)))
