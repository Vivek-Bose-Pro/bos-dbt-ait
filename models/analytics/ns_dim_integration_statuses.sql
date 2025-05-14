{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_ns_integration_statuses')}}
)

SELECT *
FROM source