{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_posting_transaction_summary') }}
)

SELECT *
FROM source