{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_credit_memo_apply_list') }}
)

SELECT *
FROM source