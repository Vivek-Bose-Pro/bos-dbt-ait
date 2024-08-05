{{config(enabled=false)}}

WITH source AS (
    SELECT
        *,
        'Installed' AS "Product Business"
    FROM  {{ ref('stg_sap_csv_sales_orders_installed') }}

        UNION ALL

    SELECT
        *,
        'Portable' AS "Product Business"
    FROM {{ ref('stg_sap_csv_sales_orders_portable') }}
)

SELECT *
FROM source

