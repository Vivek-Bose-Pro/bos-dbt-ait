{{config(enabled=true)}}

WITH source AS (
    SELECT 
        tbl1.*
        ,CASE
            WHEN tbl2."Operation" = 'Delete' THEN TRUE
            ELSE FALSE
        END AS "Deleted"
    FROM {{ref('stg_crm_accounts')}} tbl1
    LEFT JOIN {{ref('crm_audits')}} tbl2 ON tbl1."Account" = tbl2."Record GUID"
    WHERE tbl2."Record Freshness" = 1
)

SELECT *
FROM source