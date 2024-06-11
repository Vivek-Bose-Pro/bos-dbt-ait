{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_previous_transaction_line_link') }}
)

SELECT *
FROM source