{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_user_settings')}}
)

SELECT *
FROM source