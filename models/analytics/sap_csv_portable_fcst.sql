{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_sap_csv_portable_fcst')}}
)

SELECT *
FROM source