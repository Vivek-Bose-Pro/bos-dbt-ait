{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_opportunity_products')}}
)

SELECT *
FROM source