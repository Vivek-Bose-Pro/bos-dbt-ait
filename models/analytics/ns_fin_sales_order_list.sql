{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('ns_sales_order_item_list') }}
)

SELECT *
FROM source