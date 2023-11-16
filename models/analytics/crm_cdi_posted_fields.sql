{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_cdi_posted_fields')}}
)

SELECT *
FROM source