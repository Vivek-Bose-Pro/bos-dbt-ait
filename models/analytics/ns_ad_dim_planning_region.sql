{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_ad_planning_region') }}
)

SELECT *
FROM source