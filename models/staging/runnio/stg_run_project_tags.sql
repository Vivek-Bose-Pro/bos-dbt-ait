{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "ARCHIVED_PROJECT_TAGS" AS "Archived"
        ,"CREATED_AT_PROJECT_TAGS" AS "Created At"
        ,"ID_PROJECT_TAGS" AS "ID"
        ,"NAME_PROJECT_TAGS" AS "Name"
        ,"PRECOG_DELTA_KEY_PROJECT_TAGS" AS "Precognition Delta Key"
        ,"PROJECT_TAGS_PRECOG_KEY" AS "Project Tags Precognition Key"
        ,"UPDATED_AT_PROJECT_TAGS" AS "Updated At"
        ,"PRECOG_DELTA_VERSION_PROJECT_TAGS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.PROJECT_TAGS
)

SELECT *
FROM source