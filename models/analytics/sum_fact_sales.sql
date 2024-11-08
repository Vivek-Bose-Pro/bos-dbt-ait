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

SELECT *
FROM sales_union


