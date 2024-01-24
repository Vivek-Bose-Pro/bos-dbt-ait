{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('ns_credit_memo') }}
)

SELECT *
FROM source