{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_sharepoint_sites')}}
)

SELECT *
FROM source