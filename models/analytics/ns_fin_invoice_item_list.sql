{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('ns_invoice_item_list') }}
)

SELECT *
FROM source