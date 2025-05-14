{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_bi_planned_orders') }}
)

SELECT *
FROM source