{{config(enabled=true)}}

WITH audit_filter AS (
    SELECT *
    FROM {{ref('crm_audits')}}
    WHERE "Record Freshness" = 1
)

,source AS (
    SELECT 
        tbl1.*
        ,CASE
            WHEN tbl2."Operation" = 'Delete' THEN TRUE
            ELSE FALSE
        END AS "Deleted"
    FROM {{ref('stg_crm_accounts')}} tbl1
    LEFT JOIN audit_filter tbl2 ON tbl1."Account" = tbl2."Record GUID"
)

SELECT *
FROM source