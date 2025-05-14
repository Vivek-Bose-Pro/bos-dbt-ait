{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_bi_inventory_revaluation') }}
)

SELECT *
FROM source