{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_cdi_form_fields')}}
)

SELECT *
FROM source