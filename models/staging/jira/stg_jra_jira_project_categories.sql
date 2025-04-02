{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "ID" AS "ID"
        ,"SELF" AS "Self"
        ,"DESCRIPTION" AS "Description"
        ,"NAME" AS "Name"
        ,"_RIVERY_RIVER_ID" AS "Rivery River ID"
        ,"_RIVERY_RUN_ID" AS "Rivery Run ID"
        ,"_RIVERY_LAST_UPDATE" AS "Rivery Last Update"
    FROM BOS_DB.RAW.RIVERY_JIRA_JIRA_PROJECT_CATEGORY
)

SELECT *
FROM source