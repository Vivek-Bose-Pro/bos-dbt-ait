{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_inventory_item_pricing_matrix_price_list') }}
)

SELECT *
FROM source