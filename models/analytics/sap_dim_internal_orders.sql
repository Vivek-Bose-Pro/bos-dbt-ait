{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_sap_dim_internal_orders') }}
    
)

SELECT *
FROM source