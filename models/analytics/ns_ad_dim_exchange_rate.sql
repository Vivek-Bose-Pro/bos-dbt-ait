{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_ad_consolidated_exchange_rate') }}
)

SELECT *
FROM source
WHERE "To Currency Consolidated Exchange Rate" = '1'