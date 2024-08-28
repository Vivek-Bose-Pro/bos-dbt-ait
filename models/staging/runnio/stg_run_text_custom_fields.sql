{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "DESCRIPTION_TEXT_CUSTOM_FIELDS" AS "Description"
        ,"FILTERABLE_IN_PLANNER_TEXT_CUSTOM_FIELDS" AS "Filterable In Planner"
        ,"ID_TEXT_CUSTOM_FIELDS" AS "ID"
        ,"MODEL_TEXT_CUSTOM_FIELDS" AS "Model"
        ,"NAME_TEXT_CUSTOM_FIELDS" AS "Name"
        ,"PRECOG_DELTA_KEY_TEXT_CUSTOM_FIELDS" AS "Precognition Delta Key"
        ,"REQUIRED_TEXT_CUSTOM_FIELDS" AS "Required"
        ,"SHOW_IN_PLANNER_TEXT_CUSTOM_FIELDS" AS "Show In Planner"
        ,"TEXT_CUSTOM_FIELDS_PRECOG_KEY" AS "Text Custom Fields Precognition Key"
        ,"PRECOG_DELTA_VERSION_TEXT_CUSTOM_FIELDS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.TEXT_CUSTOM_FIELDS
)

SELECT *
FROM source