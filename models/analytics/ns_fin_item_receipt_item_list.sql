{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('ns_item_receipt_item_list') }}
)

SELECT *
FROM source