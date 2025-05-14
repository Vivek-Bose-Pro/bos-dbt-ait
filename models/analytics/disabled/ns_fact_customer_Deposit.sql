{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_customer_deposit') }}
)

SELECT *
FROM source