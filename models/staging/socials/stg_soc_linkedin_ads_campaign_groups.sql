{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        SELECT 
            "RUNSCHEDULE_START" AS "Run Schedule Start"
            ,"RUNSCHEDULE_END" AS "Run Schedule End"
            ,"TOTALBUDGET_CURRENCYCODE" AS "Total Budget Currency Code"
            ,"TOTALBUDGET_AMOUNT" AS "Total Budget Amount"
            ,"CHANGEAUDITSTAMPS_CREATED_TIME" AS "Change Audit Stamps Created Time"
            ,"CHANGEAUDITSTAMPS_LASTMODIFIED_TIME" AS "Change Audit Stamps Last Modified Time"
            ,"TEST" AS "Test"
            ,"NAME" AS "Name"
            ,"SERVINGSTATUSES" AS "Serving Statuses"
            ,"BACKFILLED" AS "Backfilled"
            ,"ID" AS "ID"
            ,"ALLOWEDCAMPAIGNTYPES" AS "Allowed Campaign Types"
            ,"ACCOUNT" AS "Account"
            ,"STATUS" AS "Status"
        FROM bos_db.raw.linkedin_ads_campaign_groups
    )
    SELECT *
    FROM source