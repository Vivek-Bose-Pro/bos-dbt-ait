{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_opportunity_closes')}}
)

SELECT *
FROM source