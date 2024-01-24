{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('ns_credit_memo_item_list') }}
)

SELECT *
FROM source