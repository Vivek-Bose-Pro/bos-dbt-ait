{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_var_registrations')}}
)

SELECT *
FROM source