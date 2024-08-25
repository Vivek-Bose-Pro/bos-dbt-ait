{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "HistoryId" AS "History ID"
        ,"IssueId" AS "Issue ID"
        ,"IssueKey" AS "Issue Key"
        ,"Created" AS "Created"
        ,"IssueCreatedDate" AS "Issue Created Date"
        ,"IssueUpdatedDate" AS "Issue Updated Date"
        ,"AuthorAccountId" AS "Author Account ID"
        ,"AuthorName" AS "Author Name"
        ,"AuthorDisplayName" AS "Author Display Name"
        ,"ItemField" AS "Item Field"
        ,"ItemFieldType" AS "Item Field Type"
        ,"ItemFrom" AS "Item From"
        ,"ItemFromString" AS "Item From String"
        ,"ItemTo" AS "Item To"
        ,"ItemToString" AS "Item To String"
        ,"ProjectId" AS "Project ID"
        ,"ProjectKey" AS "Project Key"
        ,"ProjectName" AS "Project Name"
    FROM BOS_DB.RAW."jira_IssueChangelogs"
)

SELECT *
FROM source