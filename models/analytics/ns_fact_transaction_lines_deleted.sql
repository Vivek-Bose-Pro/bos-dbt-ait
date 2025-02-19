{{config(enabled=true,materialized='table')}}

WITH source_dedupe AS (
    SELECT
        "Transaction ID"
        ,"Row Count"
        ,"Max Line Sequence Number"
        ,"Record Type"
        ,"ETL Load Timestamp"
    FROM {{ref('stg_ns_transaction_lines_deleted_daily')}}
    GROUP BY ALL
)

,historic_data_union AS (
    SELECT *
    FROM source_dedupe

    UNION ALL

    SELECT *
    FROM {{ref('stg_ns_csv_transaction_row_counts')}}
)

,transaction_deduping AS (
    SELECT 
        *
        ,ROW_NUMBER() OVER (
            PARTITION BY "Transaction ID" 
            ORDER BY "ETL Load Timestamp" DESC
        ) AS "Transaction ID Row Number"
    FROM source_dedupe
)

SELECT * EXCLUDE ("Transaction ID Row Number")
FROM transaction_deduping
WHERE "Transaction ID Row Number" = 1