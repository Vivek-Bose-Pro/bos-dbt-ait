{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "InternalId" AS "Accounting Period Internal ID"
        --,"AllLocked" AS "All Locked"
        ,"AllowNonGLChanges" AS "Allow Non-GL Changes"
        --,"ApLocked" AS "AP Locked"
        --,"ArLocked" AS "AR Locked"
        --,"Closed" AS "Closed"
        --,"ClosedOnDate" AS "Closed On Date"
        ,"EndDate" AS "End Date"
        --,"FiscalCalendar_InternalId" AS "Fiscal Calendar Internal ID"
        --,"FiscalCalendar_Name" AS "Fiscal Calendar Name"
        ,"IsAdjust" AS "Is Adjust"
        ,"IsQuarter" AS "Is Quarter"
        ,"IsYear" AS "Is Year"
        ,"Parent_InternalId" AS "Parent Internal ID"
        ,"Parent_Name" AS "Parent Name"
        --,"PayrollLocked" AS "Payroll Locked"
        ,"PeriodName" AS "Period Name"
        ,"StartDate" AS "Start Date"
    FROM BOS_DB.RAW."ns_AccountingPeriod"
)

SELECT *
FROM source