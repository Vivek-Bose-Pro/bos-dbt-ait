{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_sap_dim_gfs_system_table') }}
    
)

SELECT *
FROM source