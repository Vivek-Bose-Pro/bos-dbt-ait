{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_tcs_marketing_programs')}}
)

SELECT *
FROM source