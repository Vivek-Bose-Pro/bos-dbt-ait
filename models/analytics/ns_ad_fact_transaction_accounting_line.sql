{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_ad_transaction_accounting_line') }}
)

SELECT *
FROM source