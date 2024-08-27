{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        SELECT 
            "TEST" AS "Test"
            ,"NOTIFIEDONCREATIVEREJECTION" AS "Notified on Creative Rejection"
            ,"NOTIFIEDONENDOFCAMPAIGN" AS "Notified on End of Campaign"
            ,"SERVINGSTATUSES" AS "Serving Statuses"
            ,"NOTIFIEDONCAMPAIGNOPTIMIZATION" AS "Notified on Campaign Optimization"
            ,"TYPE" AS "Type"
            ,"VERSION_VERSIONTAG" AS "Version Tag"
            ,"REFERENCE" AS "Reference"
            ,"CHANGEAUDITSTAMPS_CREATED_TIME" AS "Change Audit Stamps Created Time"
            ,"CHANGEAUDITSTAMPS_LASTMODIFIED_TIME" AS "Change Audit Stamps Last Modified Time"
            ,"NOTIFIEDONCREATIVEAPPROVAL" AS "Notified on Creative Approval"
            ,"NAME" AS "Name"
            ,"CURRENCY" AS "Currency"
            ,"ID" AS "ID"
            ,"STATUS" AS "Status"
        FROM bos_db.raw.linkedin_ads_accounts
    )
    SELECT *
    FROM source