{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_sap_csv_deliveries_installed')}}
)

SELECT *
FROM source