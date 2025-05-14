{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_account') }}
)

SELECT *
FROM source