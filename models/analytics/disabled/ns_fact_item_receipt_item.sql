{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_item_receipt_item_list') }}
)

SELECT *
FROM source