{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_sap_dim_fiscal_calendar') }}
)

SELECT *
FROM source