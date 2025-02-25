{{config(enabled=true)}}

WITH source AS (
    SELECT
        *
    FROM {{ref('stg_open_orders')}}
)

/*
,deleted_transaction_line_filtering AS (
    SELECT 
        tbl1.*
        ,tbl2."Max Line Sequence Number"
    FROM source tbl1
    LEFT JOIN {{ref('ns_fact_transaction_lines_deleted')}} tbl2 ON tbl1."Id" = tbl2."Transaction ID"
    WHERE "Line Sequence Number" <= "Max Line Sequence Number" OR "Max Line Sequence Number" IS NULL
)
*/

SELECT *
FROM source
--WHERE "Max Line Sequence Number" IS NOT NULL