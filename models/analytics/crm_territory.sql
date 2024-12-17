{{config(enabled=true)}}

WITH source AS (
    SELECT tbl1.*
    FROM {{ref('stg_crm_territory')}} tbl1
    LEFT JOIN {{ref('crm_audits')}} tbl2 ON tbl1."Territory" = tbl2."Record GUID"
    WHERE tbl2."Operation" != 'Delete' AND tbl2."Record Freshness" = 1
)

SELECT *
FROM source