{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "Id" AS "ID"
        ,"Name" AS "Name"
        ,"Description" AS "Description"
        ,"Subtask" AS "Subtask"
        ,"IconUrl" AS "Icon URL"
    FROM BOS_DB.RAW."jira_IssueTypes"
)

SELECT *
FROM source