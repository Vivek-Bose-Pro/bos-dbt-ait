{{config(enabled=true)}}

WITH sap_sales AS (
    SELECT 
        *
    FROM {{ ref('stg_sap_sales') }}
)

,ns_sales AS (
    SELECT
        *
    FROM {{ ref('stg_netsuite_sales') }}
)

,sales_union AS (
    SELECT *
    FROM sap_sales

    UNION 

    SELECT *
    FROM ns_sales
)

/*
,deleted_transaction_line_filtering AS (
    SELECT 
        tbl1.*
        ,tbl2."Transaction ID"
        ,tbl2."Max Line Sequence Number"
    FROM sales_union tbl1
    LEFT JOIN {{ref('ns_fact_transaction_lines_deleted')}} tbl2 ON tbl1."Transaction" = CONCAT('INV',tbl2."Transaction ID")
    WHERE "Line Sequence Number" <= "Max Line Sequence Number" OR "Max Line Sequence Number" IS NULL
)
*/

SELECT *
FROM sales_union
ORDER BY "Transaction", "Line Sequence Number" ASC