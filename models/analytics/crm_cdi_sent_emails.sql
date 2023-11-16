{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_cdi_sent_emails')}}
)

SELECT *
FROM source