{{config(enabled=false)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_accounting_period') }}
)

SELECT *
FROM source
ORDER BY "Start Date" ASC