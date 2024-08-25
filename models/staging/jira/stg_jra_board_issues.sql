{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "Id" AS "ID"
        ,"Key" AS "Key"
        ,"BoardId" AS "Board ID"
        ,"IssueTypeId" AS "Issue Type ID"
        ,"IssueTypeName" AS "Issue Type Name"
        ,"StatusId" AS "Status ID"
        ,"StatusName" AS "Status Name"
        ,"ProjectId" AS "Project ID"
        ,"ProjectKey" AS "Project Key"
        ,"ProjectName" AS "Project Name"
        ,"ClosedSprintsAggregate" AS "Closed Sprints Aggregate"
        ,"Created" AS "Created"
        ,"Updated" AS "Updated"
    FROM BOS_DB.RAW."jira_BoardIssues"
)

SELECT *
FROM source