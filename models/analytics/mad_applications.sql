{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_mad_applications')}}
)

SELECT *
FROM source