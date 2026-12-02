SET hive.compute.query.using.stats=false;

SET hive.optimize.metadataonly=false;

SET hive.cbo.enable=false;


    SELECT
        'STOCK_RECORD',
        
        CASE
            WHEN `date` IS NULL THEN 'N'
            ELSE CONCAT(
                'V',
                HEX(
                    ENCODE(
                        CAST(`date` AS STRING),
                        'UTF-8'
                    )
                )
            )
        END
        ,

        CASE
            WHEN `open` IS NULL THEN 'N'
            ELSE CONCAT(
                'V',
                HEX(
                    ENCODE(
                        CAST(`open` AS STRING),
                        'UTF-8'
                    )
                )
            )
        END
        ,

        CASE
            WHEN `high` IS NULL THEN 'N'
            ELSE CONCAT(
                'V',
                HEX(
                    ENCODE(
                        CAST(`high` AS STRING),
                        'UTF-8'
                    )
                )
            )
        END
        ,

        CASE
            WHEN `low` IS NULL THEN 'N'
            ELSE CONCAT(
                'V',
                HEX(
                    ENCODE(
                        CAST(`low` AS STRING),
                        'UTF-8'
                    )
                )
            )
        END
        ,

        CASE
            WHEN `close` IS NULL THEN 'N'
            ELSE CONCAT(
                'V',
                HEX(
                    ENCODE(
                        CAST(`close` AS STRING),
                        'UTF-8'
                    )
                )
            )
        END
        ,

        CASE
            WHEN `adj_close` IS NULL THEN 'N'
            ELSE CONCAT(
                'V',
                HEX(
                    ENCODE(
                        CAST(`adj_close` AS STRING),
                        'UTF-8'
                    )
                )
            )
        END
        ,

        CASE
            WHEN `volume` IS NULL THEN 'N'
            ELSE CONCAT(
                'V',
                HEX(
                    ENCODE(
                        CAST(`volume` AS STRING),
                        'UTF-8'
                    )
                )
            )
        END
        ,

        CASE
            WHEN `ticker` IS NULL THEN 'N'
            ELSE CONCAT(
                'V',
                HEX(
                    ENCODE(
                        CAST(`ticker` AS STRING),
                        'UTF-8'
                    )
                )
            )
        END
        
    FROM ca2_analytics_20261202_165915_786212.stock_prices_typed;
    


    SELECT
        'TWEET_RECORD',
        
        CASE
            WHEN `id` IS NULL THEN 'N'
            ELSE CONCAT(
                'V',
                HEX(
                    ENCODE(
                        CAST(`id` AS STRING),
                        'UTF-8'
                    )
                )
            )
        END
        ,

        CASE
            WHEN `date` IS NULL THEN 'N'
            ELSE CONCAT(
                'V',
                HEX(
                    ENCODE(
                        CAST(`date` AS STRING),
                        'UTF-8'
                    )
                )
            )
        END
        ,

        CASE
            WHEN `ticker` IS NULL THEN 'N'
            ELSE CONCAT(
                'V',
                HEX(
                    ENCODE(
                        CAST(`ticker` AS STRING),
                        'UTF-8'
                    )
                )
            )
        END
        ,

        CASE
            WHEN `tweet` IS NULL THEN 'N'
            ELSE CONCAT(
                'V',
                HEX(
                    ENCODE(
                        CAST(`tweet` AS STRING),
                        'UTF-8'
                    )
                )
            )
        END
        
    FROM ca2_analytics_20261202_165915_786212.stock_tweets_typed;
    

SELECT 'INTEGRITY_EXTRACTION_COMPLETED';