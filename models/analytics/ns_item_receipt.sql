{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_item_receipt') }}
)

SELECT *
FROM source