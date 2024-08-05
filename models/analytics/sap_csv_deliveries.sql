{{config(enabled=true)}}

WITH source AS (
    SELECT
        *,
        'Installed' AS "Product Business"
    FROM  {{ ref('stg_sap_csv_deliveries_installed') }}

        UNION ALL

    SELECT
        *,
        'Portable' AS "Product Business"
    FROM {{ ref('stg_sap_csv_deliveries_portable') }}
)

SELECT *
FROM source

