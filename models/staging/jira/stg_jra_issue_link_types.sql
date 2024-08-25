{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "Id" AS "ID"
        ,"Name" AS "Name"
        ,"Inward" AS "Inward"
        ,"Outward" AS "Outward"
    FROM BOS_DB.RAW."jira_IssueLinkTypes"
)

SELECT *
FROM source