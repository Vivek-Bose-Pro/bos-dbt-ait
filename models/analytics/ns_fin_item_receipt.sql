{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('ns_item_receipt') }}
)

SELECT *
FROM source