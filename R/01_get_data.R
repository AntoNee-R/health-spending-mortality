# 01_get_data.R
# Download country-level indicators from the World Bank (WDI) and save them.
# Run from the project root:  source("R/01_get_data.R")

library(WDI)
library(dplyr)
library(here)

indicators <- c(
  u5mr      = "SH.DYN.MORT",          # under-5 mortality per 1,000 live births
  life_exp  = "SP.DYN.LE00.IN",       # life expectancy at birth, years
  health_pc = "SH.XPD.CHEX.PP.CD",    # current health expenditure per capita, PPP
  gdp_pc    = "NY.GDP.PCAP.PP.CD",    # GDP per capita, PPP
  sec_enrol = "SE.SEC.ENRR"           # gross secondary enrolment, %
)

# Pull a window of years; the analysis picks the latest year with good coverage.
raw <- WDI(
  country   = "all",
  indicator = indicators,
  start     = 2015,
  end       = 2022,
  extra     = TRUE   # adds region and income group; used to drop aggregates
)

dir.create(here("data"), showWarnings = FALSE)
write.csv(raw, here("data", "country_data_raw.csv"), row.names = FALSE)

# Quick coverage check: how many countries have complete data per year?
raw |>
  filter(region != "Aggregates") |>
  group_by(year) |>
  summarise(
    n_countries = n(),
    complete    = sum(complete.cases(u5mr, health_pc, gdp_pc, sec_enrol))
  ) |>
  print()
