{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "Id" AS "ID"
        ,"IssueId" AS "Issue ID"
        ,"IssueKey" AS "Issue Key"
        ,"IssueCreatedDate" AS "Issue Created Date"
        ,"IssueUpdatedDate" AS "Issue Updated Date"
        ,"HasScreen" AS "Has Screen"
        ,"Name" AS "Name"
        ,"ToDescription" AS "To Description"
        ,"ToId" AS "To ID"
        ,"ToName" AS "To Name"
        ,"StatusCategoryId" AS "Status Category ID"
        ,"StatusCategoryKey" AS "Status Category Key"
        ,"StatusCategoryName" AS "Status Category Name"
    FROM BOS_DB.RAW."jira_IssueTransitions"
)

SELECT *
FROM source