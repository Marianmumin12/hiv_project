here::i_am("code/04_render.R")

config_list <- config::get()

library(rmarkdown)

report_filename <- paste0(
  "hiv_report_config_",
  "cutpoint", config_list$cutpoint, "_",
  "production", config_list$production,
  ".html"
)

# rendering a report in production mode
render(
  input = "hiv_report.Rmd",
  output_file = report_filename
)

