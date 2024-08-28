{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "DESCRIPTION_SELECT_CUSTOM_FIELDS" AS "Description"
        ,"FILTERABLE_IN_PLANNER_SELECT_CUSTOM_FIELDS" AS "Filterable In Planner"
        ,"ID_SELECT_CUSTOM_FIELDS" AS "ID"
        ,"MODEL_SELECT_CUSTOM_FIELDS" AS "Model"
        ,"NAME_SELECT_CUSTOM_FIELDS" AS "Name"
        ,"PRECOG_DELTA_KEY_SELECT_CUSTOM_FIELDS" AS "Precognition Delta Key"
        ,"REQUIRED_SELECT_CUSTOM_FIELDS" AS "Required"
        ,"SELECT_CUSTOM_FIELDS_PRECOG_KEY" AS "Select Custom Fields Precognition Key"
        ,"SHOW_IN_PLANNER_SELECT_CUSTOM_FIELDS" AS "Show In Planner"
        ,"SINGLE_SELECT_SELECT_CUSTOM_FIELDS" AS "Single Select"
        ,"PRECOG_DELTA_VERSION_SELECT_CUSTOM_FIELDS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.SELECT_CUSTOM_FIELDS
)

SELECT *
FROM source