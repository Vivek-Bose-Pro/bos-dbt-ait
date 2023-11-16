{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_emails')}}
)

SELECT *
FROM source