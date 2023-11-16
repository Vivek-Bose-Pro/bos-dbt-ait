{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_competitors')}}
)

SELECT *
FROM source