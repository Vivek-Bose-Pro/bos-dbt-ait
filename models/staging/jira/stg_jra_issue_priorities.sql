{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "Id" AS "ID"
        ,"Name" AS "Name"
        ,"Description" AS "Description"
        ,"URL" AS "URL"
        ,"StatusColor" AS "Status Color"
        ,"IconUrl" AS "Icon URL"
    FROM BOS_DB.RAW."jira_IssuePriorities"
)

SELECT *
FROM source