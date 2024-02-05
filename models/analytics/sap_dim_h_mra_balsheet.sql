{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_sap_dim_h_mra_balsheet') }}
    
)

SELECT *
FROM source