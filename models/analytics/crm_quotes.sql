{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_quotes')}}
)

SELECT *
FROM source