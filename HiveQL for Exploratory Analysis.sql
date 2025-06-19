-- Basic statistics
SELECT 
    market,
    COUNT(DISTINCT symbol) as num_stocks,
    AVG(volume) as avg_volume,
    AVG(daily_return) as avg_return,
    STDDEV(daily_return) as volatility
FROM stock_market.cleaned_stocks
GROUP BY market;

-- Top performing stocks
SELECT 
    symbol,
    market,
    AVG(daily_return) as avg_return,
    STDDEV(daily_return) as volatility
FROM stock_market.cleaned_stocks
GROUP BY symbol, market
ORDER BY avg_return DESC
LIMIT 5;
