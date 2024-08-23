{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_sap_csv_materials_to_load')}}
)

SELECT *
FROM source