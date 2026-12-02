
CREATE DATABASE IF NOT EXISTS ca2_analytics_20261202_165915_786212
LOCATION '/ca2_analytics/experiments/20261202_165915_786212/hive_database';



CREATE EXTERNAL TABLE IF NOT EXISTS
ca2_analytics_20261202_165915_786212.stock_prices
(
    `date` STRING,
    `open` STRING,
    `high` STRING,
    `low` STRING,
    `close` STRING,
    `adj_close` STRING,
    `volume` STRING,
    `ticker` STRING
)
ROW FORMAT SERDE
'org.apache.hadoop.hive.serde2.OpenCSVSerde'
WITH SERDEPROPERTIES
(
    "separatorChar" = ",",
    "quoteChar" = "\"",
    "escapeChar" = "\\"
)
STORED AS TEXTFILE
LOCATION '/ca2_analytics/experiments/20261202_165915_786212/normalized/stocks'
TBLPROPERTIES
(
    "skip.header.line.count" = "1",
    "external.table.purge" = "false"
);



CREATE EXTERNAL TABLE IF NOT EXISTS
ca2_analytics_20261202_165915_786212.stock_tweets
(
    `id` STRING,
    `date` STRING,
    `ticker` STRING,
    `tweet` STRING
)
ROW FORMAT SERDE
'org.apache.hadoop.hive.serde2.OpenCSVSerde'
WITH SERDEPROPERTIES
(
    "separatorChar" = ",",
    "quoteChar" = "\"",
    "escapeChar" = "\\"
)
STORED AS TEXTFILE
LOCATION '/ca2_analytics/experiments/20261202_165915_786212/normalized/tweets'
TBLPROPERTIES
(
    "skip.header.line.count" = "1",
    "external.table.purge" = "false"
);



CREATE VIEW IF NOT EXISTS
ca2_analytics_20261202_165915_786212.stock_prices_typed
AS
SELECT
    CAST(`date` AS DATE) AS `date`,
    CAST(`open` AS DOUBLE) AS `open`,
    CAST(`high` AS DOUBLE) AS `high`,
    CAST(`low` AS DOUBLE) AS `low`,
    CAST(`close` AS DOUBLE) AS `close`,
    CAST(`adj_close` AS DOUBLE) AS `adj_close`,
    CAST(`volume` AS BIGINT) AS `volume`,
    `ticker`
FROM ca2_analytics_20261202_165915_786212.stock_prices;



CREATE VIEW IF NOT EXISTS
ca2_analytics_20261202_165915_786212.stock_tweets_typed
AS
SELECT
    `id`,
    CAST(`date` AS TIMESTAMP) AS `date`,
    `ticker`,
    `tweet`
FROM ca2_analytics_20261202_165915_786212.stock_tweets;


SELECT 'OBJECT_LIST_START';

SHOW TABLES IN ca2_analytics_20261202_165915_786212;

SELECT 'OBJECT_LIST_END';


    SELECT
        'VALIDATION_COUNT',
        'stock_prices',
        COUNT(*)
    FROM ca2_analytics_20261202_165915_786212.stock_prices;
    


    SELECT
        'VALIDATION_COUNT',
        'stock_tweets',
        COUNT(*)
    FROM ca2_analytics_20261202_165915_786212.stock_tweets;
    


    SELECT
        'VALIDATION_COUNT',
        'stock_prices_typed',
        COUNT(*)
    FROM ca2_analytics_20261202_165915_786212.stock_prices_typed;
    


    SELECT
        'VALIDATION_COUNT',
        'stock_tweets_typed',
        COUNT(*)
    FROM ca2_analytics_20261202_165915_786212.stock_tweets_typed;
    


SELECT
    'STOCK_SAMPLE',
    `date`,
    `ticker`,
    `open`,
    `high`,
    `low`,
    `close`,
    `adj_close`,
    `volume`
FROM ca2_analytics_20261202_165915_786212.stock_prices_typed
LIMIT 10;



SELECT
    'TWEET_SAMPLE',
    `id`,
    `date`,
    `ticker`,
    HEX(ENCODE(`tweet`, 'UTF-8'))
FROM ca2_analytics_20261202_165915_786212.stock_tweets_typed
LIMIT 10;


SELECT 'HIVE_BATCH_COMPLETED';