# Health spending and under-5 mortality: where do Australia and China sit?

A reproducible country-level regression analysis in R. It asks whether health expenditure per capita predicts under-5 mortality once income and education are accounted for, then examines how **Australia** and **China** compare with what the model expects.

> Status: scaffold. Fill in the summary and key findings after running the analysis.

## Question

Across countries, how is health expenditure per capita associated with under-5 mortality, adjusting for income and education, and are Australia and China above or below model expectations?

## Data

All indicators come from the World Bank World Development Indicators via the `WDI` R package (many of them originate from WHO and UN agencies).

| Variable | World Bank code | Notes |
|---|---|---|
| Under-5 mortality (per 1,000 live births) | `SH.DYN.MORT` | Outcome |
| Life expectancy at birth (years) | `SP.DYN.LE00.IN` | Secondary outcome |
| Current health expenditure per capita, PPP | `SH.XPD.CHEX.PP.CD` | Main predictor |
| GDP per capita, PPP | `NY.GDP.PCAP.PP.CD` | Confounder |
| Gross secondary school enrolment (%) | `SE.SEC.ENRR` | Confounder / education proxy |

Indicator codes and the latest year with good coverage should be verified when you first run the data script (see `R/01_get_data.R`).

## How to run

1. Install R (4.3+) and Quarto.
2. Open the project in RStudio or VS Code, then in the R console:
   ```r
   install.packages(c("tidyverse", "WDI", "broom", "here", "janitor", "ggrepel", "performance", "knitr"))
   ```
3. Pull the data: `source("R/01_get_data.R")` (writes `data/country_data_raw.csv`).
4. Render the report: `quarto render analysis.qmd`

Optional: run `renv::init()` once so package versions are recorded in `renv.lock`, which makes the project fully reproducible.

## Project layout

```
R/01_get_data.R     download and save raw data
analysis.qmd        cleaning, EDA, models, diagnostics, write-up
data/               raw and cleaned data (raw file is committed so results can be re-run offline)
figures/            exported summary figure
```

## Done when

Someone else can clone the repository, follow the steps above, and reproduce every number and figure in the report.

## Author

K. Anthony Rozario (Anto), Macquarie University.
