{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_sap_csv_serial_numbers_installed')}}
)

SELECT *
FROM source