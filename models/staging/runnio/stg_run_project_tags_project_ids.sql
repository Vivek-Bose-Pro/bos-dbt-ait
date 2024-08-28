{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "PRECOG_DELTA_KEY_PROJECT_TAGS_PROJECT_IDS" AS "Precognition Delta Key"
        ,"PROJECT_IDS_PROJECT_TAGS_PROJECT_IDS" AS "Project IDs"
        ,"PROJECT_TAGS_PRECOG_KEY" AS "Project Tags Precognition Key"
        ,"PROJECT_TAGS_PROJECT_IDS_PRECOG_KEY" AS "Project Tags Project IDs Precognition Key"
        ,"PRECOG_DELTA_VERSION_PROJECT_TAGS_PROJECT_IDS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.PROJECT_TAGS_PROJECT_IDS
)

SELECT *
FROM source