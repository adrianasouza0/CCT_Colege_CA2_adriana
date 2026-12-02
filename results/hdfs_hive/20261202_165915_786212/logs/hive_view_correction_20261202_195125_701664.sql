SET hive.compute.query.using.stats=false;

SET hive.optimize.metadataonly=false;

SET hive.cbo.enable=false;


ALTER VIEW ca2_analytics_20261202_165915_786212.stock_prices_typed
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
FROM ca2_analytics_20261202_165915_786212.stock_prices
WHERE NOT (
    
    LOWER(TRIM(COALESCE(`date`, ''))) = 'date'
    AND LOWER(TRIM(COALESCE(`ticker`, ''))) = 'ticker'
    AND LOWER(TRIM(COALESCE(`open`, ''))) = 'open'
    AND LOWER(TRIM(COALESCE(`close`, ''))) = 'close'

);



ALTER VIEW ca2_analytics_20261202_165915_786212.stock_tweets_typed
AS
SELECT
    `id`,
    CAST(`date` AS TIMESTAMP) AS `date`,
    `ticker`,
    `tweet`
FROM ca2_analytics_20261202_165915_786212.stock_tweets
WHERE NOT (
    
    LOWER(TRIM(COALESCE(`id`, ''))) = 'id'
    AND LOWER(TRIM(COALESCE(`date`, ''))) = 'date'
    AND LOWER(TRIM(COALESCE(`ticker`, ''))) = 'ticker'
    AND LOWER(TRIM(COALESCE(`tweet`, ''))) = 'tweet'

);



    SELECT
        'ANALYTICAL_COUNT',
        'stock_prices_typed',
        COUNT(*)
    FROM ca2_analytics_20261202_165915_786212.stock_prices_typed;
    


    SELECT
        'ANALYTICAL_COUNT',
        'stock_tweets_typed',
        COUNT(*)
    FROM ca2_analytics_20261202_165915_786212.stock_tweets_typed;
    


    SELECT
        'REMAINING_HEADERS',
        'stock_prices_typed',
        COUNT(*)
    FROM ca2_analytics_20261202_165915_786212.stock_prices_typed
    WHERE LOWER(TRIM(`ticker`)) = 'ticker';
    


    SELECT
        'REMAINING_HEADERS',
        'stock_tweets_typed',
        COUNT(*)
    FROM ca2_analytics_20261202_165915_786212.stock_tweets_typed
    WHERE LOWER(TRIM(`id`)) = 'id';
    

SELECT 'ANALYTICAL_VIEWS_COMPLETED';