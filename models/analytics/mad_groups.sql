{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_mad_groups')}}
)

SELECT *
FROM source