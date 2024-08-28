{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "ID_PROJECTS_CUSTOM_FIELDS_SELECT" AS "ID"
        ,"NAME_PROJECTS_CUSTOM_FIELDS_SELECT" AS "Name"
        ,"PRECOG_DELTA_KEY_PROJECTS_CUSTOM_FIELDS_SELECT" AS "Precognition Delta Key"
        ,"PROJECTS_CUSTOM_FIELDS_SELECT_PRECOG_KEY" AS "Projects Custom Fields Select Precognition Key"
        ,"PROJECTS_PRECOG_KEY" AS "Projects Precognition Key"
        ,"PRECOG_DELTA_VERSION_PROJECTS_CUSTOM_FIELDS_SELECT" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.PROJECTS_CUSTOM_FIELDS_SELECT
)

SELECT *
FROM source