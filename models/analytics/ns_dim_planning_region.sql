{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_planning_region') }}
)

SELECT *
FROM source