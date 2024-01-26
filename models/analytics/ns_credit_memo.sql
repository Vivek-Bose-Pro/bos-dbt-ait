{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_credit_memo') }}
)

SELECT *
FROM source