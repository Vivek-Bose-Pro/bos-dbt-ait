{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_inventory_item') }}
)

SELECT *
FROM source