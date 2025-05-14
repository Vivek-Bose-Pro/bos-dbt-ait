{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_transactions') }}
)

SELECT *
FROM source
WHERE NOT "Transaction Type"  IN ('_salesOrder', '_purchaseOrder')