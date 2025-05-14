{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_vendor_payment') }}
)
SELECT *
FROM source