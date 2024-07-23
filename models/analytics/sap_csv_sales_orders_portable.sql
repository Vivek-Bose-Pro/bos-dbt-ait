{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_sap_csv_sales_orders_portable')}}
)

SELECT *
FROM source