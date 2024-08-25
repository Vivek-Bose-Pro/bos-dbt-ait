{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "Key" AS "Key"
        ,"DescriptionKey" AS "Description Key"
        ,"Icon" AS "Icon"
        ,"Color" AS "Color"
    FROM BOS_DB.RAW."jira_ProjectTypes"
)

SELECT *
FROM source