{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "Id" AS "ID"
        ,"Name" AS "Name"
        ,"Description" AS "Description"
        ,"Link" AS "Link"
    FROM BOS_DB.RAW."jira_ProjectCategories"
)

SELECT *
FROM source