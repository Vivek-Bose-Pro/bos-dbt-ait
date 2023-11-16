{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_connection_roles')}}
)

SELECT *
FROM source