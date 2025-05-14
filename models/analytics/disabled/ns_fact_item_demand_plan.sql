{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_item_demand_plan') }}
)

SELECT *
FROM source