{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_sap_dim_cost_center') }}
    
)

SELECT *
FROM source