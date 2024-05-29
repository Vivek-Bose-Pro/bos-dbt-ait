{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_ad_accounting_period') }}
)

SELECT *
FROM source