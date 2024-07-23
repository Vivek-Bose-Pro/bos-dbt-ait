{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_sap_csv_invoices_installed')}}
)

SELECT *
FROM source