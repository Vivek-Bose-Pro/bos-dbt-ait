{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_cdi_email_events')}}
)

SELECT *
FROM source