{{config(enabled=true)}}

WITH audit_filter AS (
    SELECT *
    FROM {{ref('crm_audits')}}
    WHERE "Record Freshness" = 1
)

,source AS (
    SELECT tbl1.*
    FROM {{ref('stg_crm_opportunity_products')}} tbl1
    LEFT JOIN audit_filter tbl2 ON tbl1."Opportunity Product" = tbl2."Record GUID"
    WHERE tbl2."Operation" != 'Delete'
)

SELECT *
FROM source