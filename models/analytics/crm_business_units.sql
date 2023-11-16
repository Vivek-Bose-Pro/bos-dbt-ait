{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_business_units')}}
)

SELECT *
FROM source