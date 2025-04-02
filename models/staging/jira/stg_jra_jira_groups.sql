{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "LABELS" AS "Labels"
        ,"HTML" AS "HTML"
        ,"NAME" AS "Name"
        ,"GROUPID" AS "Group ID"
        ,"_RIVERY_RIVER_ID" AS "Rivery River ID"
        ,"_RIVERY_RUN_ID" AS "Rivery Run ID"
        ,"_RIVERY_LAST_UPDATE" AS "Rivery Last Update"
    FROM BOS_DB.RAW.RIVERY_JIRA_JIRA_GROUP
)

SELECT *
FROM source