{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "SubtaskId" AS "Subtask ID"
        ,"SubtaskKey" AS "Subtask Key"
        ,"IssueId" AS "Issue ID"
        ,"IssueKey" AS "Issue Key"
        ,"IssueCreatedDate" AS "Issue Created Date"
        ,"IssueUpdatedDate" AS "Issue Updated Date"
        ,"Summary" AS "Summary"
        ,"TypeId" AS "Type ID"
        ,"TypeName" AS "Type Name"
        ,"TypeDescription" AS "Type Description"
        ,"TypeSubtask" AS "Type Subtask"
        ,"PriorityId" AS "Priority ID"
        ,"PriorityName" AS "Priority Name"
        ,"StatusId" AS "Status ID"
    FROM BOS_DB.RAW."jira_IssueSubtasks"
)

SELECT *
FROM source