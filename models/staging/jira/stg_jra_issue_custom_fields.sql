{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "Id" AS "ID"
        ,"Key" AS "Key"
        ,"CustomId" AS "Custom ID"
        ,"Name" AS "Name"
        ,"CDataName" AS "C Data Name"
        ,"Orderable" AS "Orderable"
        ,"Navigable" AS "Navigable"
        ,"Searchable" AS "Searchable"
    FROM BOS_DB.RAW."jira_IssueCustomFields"
)

SELECT *
FROM source