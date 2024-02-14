{{config(enabled=true)}}

WITH source AS (
    SELECT *
  FROM  {{ ref('stg_ns_customer_item_pricing_list') }}
)

SELECT *
FROM source