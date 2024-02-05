{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_sap_csv_portable_actual')}}
)

SELECT *
FROM source