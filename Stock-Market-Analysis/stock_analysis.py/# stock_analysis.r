# stock_analysis.py
import yfinance as yf
import pandas as pd
import matplotlib.pyplot as plt

# Choose stocks to analyze
stocks = ['AAPL', 'MSFT', 'GOOGL']  # Apple, Microsoft, Google

# Download last 1 year stock data
data = yf.download(stocks, start="2025-02-01", end="2026-02-01")['Adj Close']

# Calculate 20-day moving average
ma20 = data.rolling(window=20).mean()

# Plot stock prices and moving average
plt.figure(figsize=(12,6))
for stock in stocks:
    plt.plot(data[stock], label=f"{stock} Price")
    plt.plot(ma20[stock], label=f"{stock} 20-Day MA", linestyle='--')

plt.title("Stock Prices & 20-Day Moving Average")
plt.xlabel("Date")
plt.ylabel("Price (USD)")
plt.legend()
plt.show()
