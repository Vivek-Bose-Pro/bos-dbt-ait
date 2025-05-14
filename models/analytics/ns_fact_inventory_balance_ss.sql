{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_inventory_balance_ss') }}
)

SELECT *
FROM source