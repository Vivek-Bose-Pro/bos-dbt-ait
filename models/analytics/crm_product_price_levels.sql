{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_product_price_levels')}}
)

SELECT *
FROM source