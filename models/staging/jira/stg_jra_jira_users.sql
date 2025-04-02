{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "DISPLAYNAME" AS "Display Name"
        ,"LOCALE" AS "Locale"
        ,"SELF" AS "Self"
        ,"AVATARURLS__16X16" AS "Avatar URL 16x16"
        ,"AVATARURLS__48X48" AS "Avatar URL 48x48"
        ,"AVATARURLS__24X24" AS "Avatar URL 24x24"
        ,"AVATARURLS__32X32" AS "Avatar URL 32x32"
        ,"EMAILADDRESS" AS "Email Address"
        ,"ACCOUNTTYPE" AS "Account Type"
        ,"ACTIVE" AS "Active"
        ,"TIMEZONE" AS "Timezone"
        ,"ACCOUNTID" AS "Account ID"
        ,"_RIVERY_RIVER_ID" AS "Rivery River ID"
        ,"_RIVERY_RUN_ID" AS "Rivery Run ID"
        ,"_RIVERY_LAST_UPDATE" AS "Rivery Last Update"
    FROM BOS_DB.RAW.RIVERY_JIRA_JIRA_USER
)

SELECT *
FROM source