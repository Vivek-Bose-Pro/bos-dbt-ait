{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "Id" AS "ID"
        ,"InwardIssueId" AS "Inward Issue ID"
        ,"InwardIssueKey" AS "Inward Issue Key"
        ,"OutWardIssueId" AS "Outward Issue ID"
        ,"OutwardIssueKey" AS "Outward Issue Key"
        ,"IssueId" AS "Issue ID"
        ,"IssueKey" AS "Issue Key"
        ,"IssueCreatedDate" AS "Issue Created Date"
        ,"IssueUpdatedDate" AS "Issue Updated Date"
        ,"TypeId" AS "Type ID"
        ,"TypeName" AS "Type Name"
    FROM BOS_DB.RAW."jira_IssueLinks"
)

SELECT *
FROM source