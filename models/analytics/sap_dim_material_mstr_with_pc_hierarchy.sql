{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_sap_dim_material_mstr_with_pc_hierarchy') }}
    
)

SELECT *
FROM source