{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_purchase_order_item_list') }}
)

SELECT *
FROM source
WHERE NOT "Item List Item Name"  IN ('Subtotal', 'SUBTOTAL')