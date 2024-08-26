{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "Id" AS "ID"
        ,"Name" AS "Name"
        ,"Description" AS "Description"
        ,"CategoryId" AS "Category ID"
        ,"CategoryKey" AS "Category Key"
    FROM BOS_DB.RAW."jira_Statuses"
)

SELECT *
FROM source