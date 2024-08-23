{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_fiscal_calendar')}}
)

SELECT *
FROM source