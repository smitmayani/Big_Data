-- Overview per market
SELECT
    market,
    COUNT(DISTINCT symbol) AS symbols,
    COUNT(*) AS trading_rows,
    ROUND(AVG(volume)) AS avg_volume,
    ROUND(STDDEV(daily_return) * 100, 2) AS daily_volatility_pct
FROM stock_market.clean_prices
GROUP BY market
ORDER BY market;

-- Total return per symbol, top five
WITH ranked AS (
    SELECT
        market, symbol, close,
        ROW_NUMBER() OVER (PARTITION BY market, symbol ORDER BY trade_date) AS first_day,
        ROW_NUMBER() OVER (PARTITION BY market, symbol ORDER BY trade_date DESC) AS last_day
    FROM stock_market.clean_prices
)
SELECT
    market,
    symbol,
    ROUND((MAX(CASE WHEN last_day = 1 THEN close END)
         / MAX(CASE WHEN first_day = 1 THEN close END) - 1) * 100, 1) AS total_return_pct
FROM ranked
GROUP BY market, symbol
ORDER BY total_return_pct DESC
LIMIT 5;
