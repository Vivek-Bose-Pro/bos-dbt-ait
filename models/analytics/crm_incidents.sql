{{config(enabled=true)}}

WITH source AS (
    SELECT tbl1.*
    FROM {{ref('stg_crm_incidents')}} tbl1
    LEFT JOIN {{ref('crm_audits')}} tbl2 ON tbl1."Case" = tbl2."Record GUID"
    WHERE tbl2."Operation" != 'Delete'
)

SELECT *
FROM source