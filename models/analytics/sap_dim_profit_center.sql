{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_sap_dim_profit_center') }}
    
)

SELECT *
FROM source