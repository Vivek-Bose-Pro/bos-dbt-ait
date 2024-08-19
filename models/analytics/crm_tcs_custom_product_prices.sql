{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_tcs_custom_product_prices')}}
)

SELECT *
FROM source