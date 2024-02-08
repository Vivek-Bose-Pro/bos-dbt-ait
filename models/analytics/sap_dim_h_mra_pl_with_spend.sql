{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_sap_dim_h_mra_pl_with_spend') }}
    
)

SELECT *
FROM source