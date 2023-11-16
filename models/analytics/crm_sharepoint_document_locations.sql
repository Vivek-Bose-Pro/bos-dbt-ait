{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_sharepoint_document_locations')}}
)

SELECT *
FROM source