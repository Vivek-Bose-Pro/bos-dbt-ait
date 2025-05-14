{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_invoice_item_list') }}
)

SELECT *
FROM source