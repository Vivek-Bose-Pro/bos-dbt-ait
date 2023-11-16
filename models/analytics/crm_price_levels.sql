{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_price_levels')}}
)

SELECT *
FROM source