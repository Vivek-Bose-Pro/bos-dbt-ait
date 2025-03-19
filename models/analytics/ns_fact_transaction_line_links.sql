{{config(enabled=false,materialized='table')}}

WITH latest_version AS (
    SELECT
        *
        ,MAX("ETL Load Timestamp") OVER (PARTITION BY "Changed Transaction") AS "Transaction Latest Version"
        ,MAX("Last Modified Date") OVER (PARTITION BY "Previous Document", "Previous Line", "Next Document", "Next Line", "Link Type") AS "Latest Link"
    FROM {{ref('stg_ns_transaction_line_links_daily')}}
    WHERE "ETL Load Timestamp" >= '2025-02-19T00:00:00'
)

,latest_version_dedupe AS (
    SELECT DISTINCT
        "Foreign Amount"
        ,"Last Modified Date"
        ,"Link Type"
        ,"Next Document"
        ,"Next Line"
        ,"Next Type"
        ,"Previous Document"
        ,"Previous Line"
        ,"Previous Type"
    FROM latest_version
    WHERE
        "ETL Load Timestamp" = "Transaction Latest Version"
        AND "Last Modified Date" = "Latest Link"
)

,historical_cleaned AS (
    SELECT
        tbl1.*
    FROM {{ref('stg_ns_csv_transaction_links_historical')}} tbl1
    LEFT JOIN latest_version tbl2 ON tbl2."ETL Load Timestamp" = tbl2."Transaction Latest Version"
        AND (
            tbl1."Previous Document" = tbl2."Changed Transaction"
            OR tbl1."Next Document" = tbl2."Changed Transaction"
        )
    WHERE tbl2."Changed Transaction" IS NULL
)

,data_union AS (
    SELECT
        "Link Type"
        ,"Previous Type"
        ,"Previous Document"
        ,"Previous Line"
        ,"Next Type"
        ,"Next Document"
        ,"Next Line"
        ,"Foreign Amount"
        ,"Last Modified Date"
        ,'Historical' AS "Data Source"
    FROM historical_cleaned

    UNION

    SELECT
        "Link Type"
        ,"Previous Type"
        ,"Previous Document"
        ,"Previous Line"
        ,"Next Type"
        ,"Next Document"
        ,"Next Line"
        ,"Foreign Amount"
        ,"Last Modified Date"
        ,'Daily Load' AS "Data Source"
    FROM latest_version_dedupe
)

SELECT *
FROM data_union


/*
,source AS (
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
        ,"Changed Transaction"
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
*/