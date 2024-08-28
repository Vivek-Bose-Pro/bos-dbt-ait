{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "COUNTRY_CODE_HOLIDAY_GROUPS" AS "Country Code"
        ,"COUNTRY_NAME_HOLIDAY_GROUPS" AS "Country Name"
        ,"HOLIDAY_GROUPS_PRECOG_KEY" AS "Holiday Groups Precognition Key"
        ,"ID_HOLIDAY_GROUPS" AS "ID"
        ,"NAME_HOLIDAY_GROUPS" AS "Name"
        ,"PRECOG_DELTA_KEY_HOLIDAY_GROUPS" AS "Precognition Delta Key"
        ,"REGION_NAME_HOLIDAY_GROUPS" AS "Region Name"
        ,"PRECOG_DELTA_VERSION_HOLIDAY_GROUPS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.HOLIDAY_GROUPS
)

SELECT *
FROM source