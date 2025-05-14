{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_item_fulfillment_item_list_inventory_detail') }}
)

SELECT *
FROM source