{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_sap_csv_invoices_portable')}}
)

SELECT *
FROM source