{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_sap_csv_locations')}}
)

SELECT *
FROM source