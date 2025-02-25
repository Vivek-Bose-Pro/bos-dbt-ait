{{config(enabled=true,materialized='table')}}

WITH data_union AS (
    SELECT *
    FROM {{ref('stg_ns_csv_transaction_accounting_line_cost_components')}}

    UNION ALL

    SELECT *
    FROM {{ref('stg_ns_transaction_accounting_line_cost_components_daily')}}
)

,data_deduplicaiton AS (
    SELECT *
    FROM (
        SELECT 
            *
            ,ROW_NUMBER() OVER (
                PARTITION BY "Transaction","Transaction Line"
                ORDER BY "ETL Load Timestamp" DESC
            ) AS "Transaction Line Row Count"
        FROM data_union
    ) tbl
    WHERE "Transaction Line Row Count" = 1
)

SELECT * EXCLUDE ("Transaction Line Row Count")
FROM data_deduplicaiton
ORDER BY "Transaction" DESC, "Transaction Line" ASC