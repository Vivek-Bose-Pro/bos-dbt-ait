{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_connections')}}
)

SELECT *
FROM source