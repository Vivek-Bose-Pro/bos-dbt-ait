{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "Id" AS "ID"
        ,"Name" AS "Name"
        ,"Description" AS "Description"
        ,"URL" AS "URL"
    FROM BOS_DB.RAW."jira_IssueResolutions"
)

SELECT *
FROM source