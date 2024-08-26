{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "Id" AS "ID"
        ,"Key" AS "Key"
        ,"Name" AS "Name"
        ,"Description" AS "Description"
        ,"LeadAccountId" AS "Lead Account ID"
        ,"LeadEmailAddress" AS "Lead Email Address"
        ,"LeadDisplayName" AS "Lead Display Name"
        ,"ComponentsAggregate" AS "Components Aggregate"
        ,"IssueTypesAggregate" AS "Issue Types Aggregate"
        ,"Url" AS "URL"
        ,"Email" AS "Email"
        ,"AssigneeType" AS "Assignee Type"
        ,"VersionsAggregate" AS "Versions Aggregate"
        ,"RolesAggregate" AS "Roles Aggregate"
        ,"ProjectKeysAggregate" AS "Project Keys Aggregate"
        ,"ProjectCategoryId" AS "Project Category ID"
        ,"ProjectCategoryName" AS "Project Category Name"
        ,"ProjectCategoryDescription" AS "Project Category Description"
        ,"ProjectTypeKey" AS "Project Type Key"
        ,"Simplified" AS "Simplified"
    FROM BOS_DB.RAW."jira_Projects"
)

SELECT *
FROM source