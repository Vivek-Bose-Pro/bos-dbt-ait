{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_system_user_roles')}}
)

SELECT *
FROM source