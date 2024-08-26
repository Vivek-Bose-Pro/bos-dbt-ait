{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "Id" AS "ID"
        ,"Name" AS "Name"
        ,"IssueId" AS "Issue ID"
        ,"IssueKey" AS "Issue Key"
        ,"IssueCreatedDate" AS "Issue Created Date"
        ,"IssueUpdatedDate" AS "Issue Updated Date"
        ,"Description" AS "Description"
    FROM BOS_DB.RAW."jira_IssueComponents"
)

SELECT *
FROM source