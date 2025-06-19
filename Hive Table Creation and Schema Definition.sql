-- Start Hive metastore and HiveServer2
hive --service metastore &
hiveserver2 &
-- Connect to Hive
beeline -u jdbc:hive2://localhost:10000 -n hadoop
-- Create database
CREATE DATABASE stock_market;
USE stock_market;
-- Create external table for all stocks
CREATE EXTERNAL TABLE all_stocks (
    exchange STRING,
    symbol STRING,
    date DATE,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE,
    adj_close DOUBLE,
    volume BIGINT
)
PARTITIONED BY (market STRING)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE
LOCATION '/stock_data/';

-- Add partitions for each market
ALTER TABLE all_stocks ADD PARTITION (market='forbes2000') LOCATION '/stock_data/forbes2000/';
ALTER TABLE all_stocks ADD PARTITION (market='nasdaq') LOCATION '/stock_data/nasdaq/';
ALTER TABLE all_stocks ADD PARTITION (market='nyse') LOCATION '/stock_data/nyse/';
ALTER TABLE all_stocks ADD PARTITION (market='sp500') LOCATION '/stock_data/sp500/';

-- Create a view for cleaned data
CREATE VIEW cleaned_stocks AS
SELECT 
    market,
    symbol,
    date,
    open,
    high,
    low,
    close,
    adj_close,
    volume,
    (close - LAG(close, 1) OVER (PARTITION BY symbol ORDER BY date)) / LAG(close, 1) OVER (PARTITION BY symbol ORDER BY date) AS daily_return
FROM all_stocks;