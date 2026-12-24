library(quantmod)
library(TTR)
library(dplyr)

load_stock_data <- function(file_path = "portfolio.txt",
                            from = Sys.Date() - 365,
                            to = Sys.Date()) {
  tickers <- trimws(readLines(file_path, warn = FALSE))
  tickers <- tickers[nzchar(tickers)]

  stock_list <- lapply(tickers, function(sym) {
    tryCatch(
      {
        raw_xts <- getSymbols(sym, src = "yahoo", from = from, to = to, auto.assign = FALSE)
        adj_close <- Ad(raw_xts)
        vol <- Vo(raw_xts)
        data.frame(
          date = index(raw_xts),
          ticker = sym,
          close = as.numeric(Cl(raw_xts)),
          adjusted = as.numeric(adj_close),
          volume = as.numeric(vol),
          stringsAsFactors = FALSE
        )
      },
      error = function(e) {
        warning(paste("Failed to load", sym, ":", e$message))
        NULL
      }
    )
  })

  bind_rows(stock_list)
}

calculate_statistics <- function(df) {
  df %>%
    arrange(ticker, date) %>%
    group_by(ticker) %>%
    mutate(
      prev_adj = dplyr::lag(adjusted, 1),
      daily_return = (adjusted / prev_adj) - 1,
      sma_20 = SMA(adjusted, n = 20),
      ema_20 = EMA(adjusted, n = 20),
      rsi_14 = RSI(adjusted, n = 14)
    ) %>%
    ungroup()
}

