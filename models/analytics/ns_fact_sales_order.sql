{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_sales_order_item_list') }}
)

SELECT *
FROM source