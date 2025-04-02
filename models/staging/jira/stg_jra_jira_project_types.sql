{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "COLOR" AS "Color"
        ,"DESCRIPTIONI18NKEY" AS "Description I18N Key"
        ,"FORMATTEDKEY" AS "Formatted Key"
        ,"KEY" AS "Key"
        ,"ICON" AS "Icon"
        ,"_RIVERY_RIVER_ID" AS "Rivery River ID"
        ,"_RIVERY_RUN_ID" AS "Rivery Run ID"
        ,"_RIVERY_LAST_UPDATE" AS "Rivery Last Update"
    FROM BOS_DB.RAW.RIVERY_JIRA_JIRA_PROJECT_TYPE
)

SELECT *
FROM source