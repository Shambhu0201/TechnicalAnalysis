
# BDA400 – Assignment 2: Technical Analysis (Preliminary Stage)

**Course:** BDA400 – Data Science Tools and Techniques (CDI College)  
**Portfolio:** `AAPL`, `MSFT`, `GOOGL`, `AMZN`, `NVDA` (`portfolio.txt`)  
**Environment:** R 4.6.2, RStudio Desktop (`quantmod`, `TTR`, `dplyr`, `ggplot2`)

## Folder Contents
- `portfolio.txt` – Stock symbols (one per line).
- `data_and_stats.R` – Defines `load_stock_data()` (imports Yahoo Finance data with error handling) and `calculate_statistics()` (computes returns and technical indicators).
- `display_output.R` – Sources `data_and_stats.R`, prints `summary_tbl`, and plots faceted adjusted close prices with `ggplot2`.

## Execution Order
1. Set working directory to `Assignment_02/` (or `C:\TechnicalAnalysis\Assignment_02`).
2. Run `source("data_and_stats.R")`.
3. Run `source("display_output.R")`.

## Notes
- Yahoo Finance can occasionally drop a ticker connection mid-run (for example, a transient `GOOGL` TLS warning); re-running `load_stock_data()` or adding a short retry/pause resolves it.
- Before final grading, confirm `calculate_statistics()` explicitly exposes all five required metrics (moving average, mean, true mode or explicit no-mode for continuous prices, median, and standard deviation).
