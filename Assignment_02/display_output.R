library(ggplot2)
library(dplyr)

source("data_and_stats.R")

prices <- load_stock_data()
stats_df <- calculate_statistics(prices)

summary_tbl <- stats_df %>%
  group_by(ticker) %>%
  summarise(
    rows = n(),
    latest_date = max(date, na.rm = TRUE),
    latest_adj = dplyr::last(adjusted),
    mean_daily_return = mean(daily_return, na.rm = TRUE),
    latest_rsi_14 = dplyr::last(rsi_14),
    .groups = "drop"
  )

print(summary_tbl)

p <- ggplot(stats_df, aes(x = date, y = adjusted, color = ticker)) +
  geom_line(linewidth = 0.8) +
  facet_wrap(~ ticker, scales = "free_y") +
  labs(
    title = "Portfolio Adjusted Close Prices",
    x = "Date",
    y = "Adjusted Close"
  ) +
  theme_minimal()

print(p)
