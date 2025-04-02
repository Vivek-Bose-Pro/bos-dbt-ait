{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "STARTDATE" AS "Start Date"
        ,"STATE" AS "State"
        ,"ID" AS "ID"
        ,"ORIGINBOARDID" AS "Origin Board ID"
        ,"SELF" AS "Self"
        ,"ENDDATE" AS "End Date"
        ,"GOAL" AS "Goal"
        ,"COMPLETEDATE" AS "Complete Date"
        ,"NAME" AS "Name"
        ,"_RIVERY_RIVER_ID" AS "Rivery River ID"
        ,"_RIVERY_RUN_ID" AS "Rivery Run ID"
        ,"_RIVERY_LAST_UPDATE" AS "Rivery Last Update"
    FROM BOS_DB.RAW.RIVERY_JIRA_JIRA_SPRINT
)

SELECT *
FROM source