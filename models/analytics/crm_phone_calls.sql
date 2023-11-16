{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_phone_calls')}}
)

SELECT *
FROM source