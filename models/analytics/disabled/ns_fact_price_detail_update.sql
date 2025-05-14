{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_price_detail_update') }}
)

SELECT *
FROM source