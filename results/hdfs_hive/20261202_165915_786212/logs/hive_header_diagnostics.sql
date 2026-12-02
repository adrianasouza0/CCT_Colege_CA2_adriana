SELECT 'STOCK_TABLE_PROPERTIES_START';

SHOW TBLPROPERTIES ca2_analytics_20261202_165915_786212.stock_prices;

SELECT 'STOCK_TABLE_PROPERTIES_END';

SELECT 'TWEET_TABLE_PROPERTIES_START';

SHOW TBLPROPERTIES ca2_analytics_20261202_165915_786212.stock_tweets;

SELECT 'TWEET_TABLE_PROPERTIES_END';

SET hive.compute.query.using.stats=false;

SET hive.optimize.metadataonly=false;

SET hive.cbo.enable=false;

SET hive.compute.query.using.stats;

SET hive.optimize.metadataonly;

SET hive.cbo.enable;


SELECT
    'HEADER_VALIDATION',
    'stock_prices',
    COUNT(*)
FROM ca2_analytics_20261202_165915_786212.stock_prices
WHERE LOWER(TRIM(`date`)) = 'date'
  AND LOWER(TRIM(`ticker`)) = 'ticker'
  AND LOWER(TRIM(`open`)) = 'open'
  AND LOWER(TRIM(`close`)) = 'close';



SELECT
    'HEADER_VALIDATION',
    'stock_tweets',
    COUNT(*)
FROM ca2_analytics_20261202_165915_786212.stock_tweets
WHERE LOWER(TRIM(`id`)) = 'id'
  AND LOWER(TRIM(`date`)) = 'date'
  AND LOWER(TRIM(`ticker`)) = 'ticker'
  AND LOWER(TRIM(`tweet`)) = 'tweet';



    SELECT
        'DIRECT_COUNT',
        'stock_prices',
        COUNT(*)
    FROM ca2_analytics_20261202_165915_786212.stock_prices;
    


    SELECT
        'DIRECT_COUNT',
        'stock_tweets',
        COUNT(*)
    FROM ca2_analytics_20261202_165915_786212.stock_tweets;
    


    SELECT
        'DIRECT_COUNT',
        'stock_prices_typed',
        COUNT(*)
    FROM ca2_analytics_20261202_165915_786212.stock_prices_typed;
    


    SELECT
        'DIRECT_COUNT',
        'stock_tweets_typed',
        COUNT(*)
    FROM ca2_analytics_20261202_165915_786212.stock_tweets_typed;
    


SELECT
    'NON_HEADER_COUNT',
    'stock_prices',
    COUNT(*)
FROM ca2_analytics_20261202_165915_786212.stock_prices
WHERE NOT (
    LOWER(TRIM(COALESCE(`date`, ''))) = 'date'
    AND LOWER(TRIM(COALESCE(`ticker`, ''))) = 'ticker'
    AND LOWER(TRIM(COALESCE(`open`, ''))) = 'open'
    AND LOWER(TRIM(COALESCE(`close`, ''))) = 'close'
);



SELECT
    'NON_HEADER_COUNT',
    'stock_tweets',
    COUNT(*)
FROM ca2_analytics_20261202_165915_786212.stock_tweets
WHERE NOT (
    LOWER(TRIM(COALESCE(`id`, ''))) = 'id'
    AND LOWER(TRIM(COALESCE(`date`, ''))) = 'date'
    AND LOWER(TRIM(COALESCE(`ticker`, ''))) = 'ticker'
    AND LOWER(TRIM(COALESCE(`tweet`, ''))) = 'tweet'
);


SELECT 'HEADER_DIAGNOSTICS_COMPLETED';