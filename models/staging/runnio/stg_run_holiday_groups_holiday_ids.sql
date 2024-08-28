{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "HOLIDAY_GROUPS_HOLIDAY_IDS_PRECOG_KEY" AS "Holiday Groups Holiday IDs Precognition Key"
        ,"HOLIDAY_GROUPS_PRECOG_KEY" AS "Holiday Groups Precognition Key"
        ,"HOLIDAY_IDS_HOLIDAY_GROUPS_HOLIDAY_IDS" AS "Holiday IDs"
        ,"PRECOG_DELTA_KEY_HOLIDAY_GROUPS_HOLIDAY_IDS" AS "Precognition Delta Key"
        ,"PRECOG_DELTA_VERSION_HOLIDAY_GROUPS_HOLIDAY_IDS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.HOLIDAY_GROUPS_HOLIDAY_IDS
)

SELECT *
FROM source