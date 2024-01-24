{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('ns_invoice') }}
)

SELECT *
FROM source