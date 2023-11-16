{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_accounts')}}
)

SELECT *
FROM source