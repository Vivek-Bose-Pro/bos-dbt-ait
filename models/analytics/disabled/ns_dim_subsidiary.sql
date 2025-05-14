{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_subsidiary') }}
)

SELECT *
FROM source