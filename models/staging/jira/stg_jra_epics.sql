{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "Id" AS "ID"
        ,"Key" AS "Key"
        ,"BoardId" AS "Board ID"
        ,"Name" AS "Name"
        ,"Done" AS "Done"
        ,"ColorKey" AS "Color Key"
        ,"Summary" AS "Summary"
    FROM BOS_DB.RAW."jira_Epics"
)

SELECT *
FROM source