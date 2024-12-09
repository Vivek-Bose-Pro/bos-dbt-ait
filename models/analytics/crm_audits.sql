{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_audits')}}
)

SELECT *
FROM source