{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "Id" AS "ID"
        ,"Key" AS "Key"
        ,"Name" AS "Name"
        ,"Custom" AS "Custom"
        ,"Orderable" AS "Orderable"
        ,"Navigable" AS "Navigable"
        ,"Searchable" AS "Searchable"
    FROM BOS_DB.RAW."jira_Fields"
)

SELECT *
FROM source