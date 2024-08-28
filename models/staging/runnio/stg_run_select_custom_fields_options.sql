{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "ID_SELECT_CUSTOM_FIELDS_OPTIONS" AS "ID"
        ,"NAME_SELECT_CUSTOM_FIELDS_OPTIONS" AS "Name"
        ,"PRECOG_DELTA_KEY_SELECT_CUSTOM_FIELDS_OPTIONS" AS "Precognition Delta Key"
        ,"SELECT_CUSTOM_FIELDS_OPTIONS_PRECOG_KEY" AS "Select Custom Fields Options Precognition Key"
        ,"SELECT_CUSTOM_FIELDS_PRECOG_KEY" AS "Select Custom Fields Precognition Key"
        ,"PRECOG_DELTA_VERSION_SELECT_CUSTOM_FIELDS_OPTIONS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.SELECT_CUSTOM_FIELDS_OPTIONS
)

SELECT *
FROM source