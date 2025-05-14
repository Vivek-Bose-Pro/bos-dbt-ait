{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_inventory_adjustment_inventory_list_inventory_detail') }}
)

SELECT *
FROM source