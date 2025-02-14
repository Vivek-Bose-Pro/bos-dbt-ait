{{config(enabled=true,materialized='table')}}

WITH source_dedupe AS (
    SELECT
        "Foreign Amount"
        ,"Last Modified Date"
        ,"Link Type"
        ,"Next Document"
        ,"Next Line"
        ,"Next Type"
        ,"Previous Document"
        ,"Previous Line"
        ,"Previous Type"
        ,"ETL Load Timestamp"
    FROM {{ref('stg_ns_transaction_line_links_daily')}}
    GROUP BY ALL
)

,historic_data_union AS (
    SELECT *
    FROM source_dedupe

    UNION ALL

    SELECT *
    FROM {{ref('stg_ns_csv_transaction_links_historical')}}
)

,prev_data_ranking AS (
    SELECT 
        *
        ,ROW_NUMBER() OVER (
            PARTITION BY "Previous Document" 
            ORDER BY "ETL Load Timestamp" DESC
        ) AS "Previous Doc Row Number"
    FROM historic_data_union
)

,prev_data_filtering AS (
    SELECT *
    FROM prev_data_ranking
    WHERE "Previous Doc Row Number" = 1
)

,next_data_ranking AS (
    SELECT
        *
        ,ROW_NUMBER() OVER (
            PARTITION BY "Next Document" 
            ORDER BY "ETL Load Timestamp" DESC
        ) AS "Next Doc Row Number"
    FROM prev_data_filtering
)

,next_data_filtering AS (
    SELECT *
    FROM next_data_ranking
    WHERE "Next Doc Row Number" = 1
)

SELECT * EXCLUDE ("Previous Doc Row Number", "Next Doc Row Number")
FROM next_data_filtering