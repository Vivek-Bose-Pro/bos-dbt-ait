{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_tasks')}}
)

SELECT *
FROM source