{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "AccountId" AS "Account ID"
        ,"GroupName" AS "Group Name"
        ,"GroupId" AS "Group ID"
        ,"DisplayName" AS "Display Name"
        ,"EmailAddress" AS "Email Address"
        ,"Active" AS "Active"
        ,"TimeZone" AS "Time Zone"
        ,"Locale" AS "Locale"
        ,"AccountType" AS "Account Type"
        ,"Products" AS "Products"
    FROM BOS_DB.RAW."jira_Users"
)

SELECT *
FROM source