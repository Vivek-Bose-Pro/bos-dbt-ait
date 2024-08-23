{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_sap_csv_shipping_conditions')}}
)

SELECT *
FROM source