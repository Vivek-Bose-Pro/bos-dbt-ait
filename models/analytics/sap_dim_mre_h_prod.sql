{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_sap_dim_mre_h_prod') }}
    
)

SELECT *
FROM source