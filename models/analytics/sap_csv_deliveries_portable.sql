{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_sap_csv_deliveries_portable')}}
)

SELECT *
FROM source