{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_cdi_automations')}}
)

SELECT *
FROM source