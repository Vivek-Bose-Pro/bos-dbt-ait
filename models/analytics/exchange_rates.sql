{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_exchange_rates_plan')}}
)

SELECT *
FROM source