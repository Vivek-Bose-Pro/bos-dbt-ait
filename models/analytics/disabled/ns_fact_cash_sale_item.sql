{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_cash_sale_item_list') }}
)

SELECT *
FROM source