{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_customer_group_pricing_list') }}
)

SELECT *
FROM source