{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('ns_sales_order') }}
)

SELECT *
FROM source