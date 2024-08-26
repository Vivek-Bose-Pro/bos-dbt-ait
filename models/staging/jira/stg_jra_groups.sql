{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "Id" AS "ID"
        ,"Name" AS "Name"
        ,"Html" AS "HTML"
        ,"LabelsAggregate" AS "Labels Aggregate"
    FROM BOS_DB.RAW."jira_Groups"
)

SELECT *
FROM source