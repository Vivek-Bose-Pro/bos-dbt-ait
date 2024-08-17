{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_categories')}}
)

SELECT *
FROM source