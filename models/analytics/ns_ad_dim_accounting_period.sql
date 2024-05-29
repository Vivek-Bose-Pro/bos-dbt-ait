{{config(enabled=true)}}

WITH source AS (
    SELECT 
    a."Accounting Period Precog Key"
    ,a."All Locked"
    ,a."Allow Non-GL Changes"
    ,a."AP Locked"
    ,a."AR Locked"
    ,a."Closed"
    ,a."Closed On Date"
    ,a."End Date"
    ,a."ID Accounting Period"
    ,a."Is Adjust"
    ,a."Is Inactive"
    ,a."Is Posting"
    ,a."Is Quarter"
    ,a."Is Year"
    ,a."Last Modified Date"
    ,a."Parent"
    ,p."Period Name" AS "Parent Name"
    ,a."Period Name"
    ,a."Precog Delta Key"
    ,a."Precog Delta Version"
    ,a."Start Date"
    FROM {{ ref('stg_ns_ad_accounting_period') }} a
    LEFT JOIN {{ ref('stg_ns_ad_accounting_period') }} p
    ON a."Parent" = p."Accounting Period Precog Key"
)

SELECT *
FROM source