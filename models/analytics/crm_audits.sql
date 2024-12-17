{{config(enabled=true)}}

WITH source AS (
    SELECT 
        *
        ,ROW_NUMBER() OVER (PARTITION BY "Record GUID" ORDER BY "Changed Date" DESC) AS "Record Freshness"
    FROM {{ref('stg_crm_audits')}}
)

SELECT *
FROM source