{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "ID_PROJECTS_CUSTOM_FIELDS_SELECT_VALS" AS "ID"
        ,"NAME_PROJECTS_CUSTOM_FIELDS_SELECT_VALS" AS "Name"
        ,"PRECOG_DELTA_KEY_PROJECTS_CUSTOM_FIELDS_SELECT_VALS" AS "Precognition Delta Key"
        ,"PROJECTS_CUSTOM_FIELDS_SELECT_PRECOG_KEY" AS "Projects Custom Fields Select Precognition Key"
        ,"PROJECTS_CUSTOM_FIELDS_SELECT_VALS_PRECOG_KEY" AS "Projects Custom Fields Select Values Precognition Key"
        ,"PRECOG_DELTA_VERSION_PROJECTS_CUSTOM_FIELDS_SELECT_VALS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.PROJECTS_CUSTOM_FIELDS_SELECT_VALS
)

SELECT *
FROM source