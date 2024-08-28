{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "ID_PROJECTS_TAGS" AS "ID"
        ,"NAME_PROJECTS_TAGS" AS "Name"
        ,"PRECOG_DELTA_KEY_PROJECTS_TAGS" AS "Precognition Delta Key"
        ,"PROJECTS_PRECOG_KEY" AS "Projects Precognition Key"
        ,"PROJECTS_TAGS_PRECOG_KEY" AS "Projects Tags Precognition Key"
        ,"PRECOG_DELTA_VERSION_PROJECTS_TAGS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.PROJECTS_TAGS
)

SELECT *
FROM source