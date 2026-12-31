-- Raw price files, one folder per market. ${data_dir} is the folder with the CSV files.
CREATE DATABASE IF NOT EXISTS stock_market;

DROP TABLE IF EXISTS stock_market.raw_prices;

CREATE EXTERNAL TABLE stock_market.raw_prices (
    symbol STRING,
    trade_date DATE,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE,
    volume BIGINT
)
PARTITIONED BY (market STRING)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
STORED AS TEXTFILE
LOCATION '${data_dir}';

-- Find the market=... folders
MSCK REPAIR TABLE stock_market.raw_prices;

-- Cleaned prices: no header lines, incomplete rows or duplicates, plus the daily return
CREATE OR REPLACE VIEW stock_market.clean_prices AS
WITH valid AS (
    SELECT DISTINCT market, symbol, trade_date, open, high, low, close, volume
    FROM stock_market.raw_prices
    WHERE trade_date IS NOT NULL AND close > 0
)
SELECT
    *,
    close / LAG(close) OVER (PARTITION BY market, symbol ORDER BY trade_date) - 1 AS daily_return
FROM valid;
