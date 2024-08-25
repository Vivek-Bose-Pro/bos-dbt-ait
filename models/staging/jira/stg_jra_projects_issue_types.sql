{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "Id" AS "ID"
        ,"ProjectId" AS "Project ID"
        ,"ProjectName" AS "Project Name"
        ,"Name" AS "Name"
        ,"Description" AS "Description"
        ,"Subtask" AS "Subtask"
        ,"IconUrl" AS "Icon URL"
        ,"AvatarId" AS "Avatar ID"
    FROM BOS_DB.RAW."jira_ProjectsIssueTypes"
)

SELECT *
FROM source