{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_ad_consolidated_exchange_rate') }}
)

SELECT *
FROM source
WHERE "To Currency" = '1'
AND "To Subsidiary" = '1'
GROUP BY ALL
