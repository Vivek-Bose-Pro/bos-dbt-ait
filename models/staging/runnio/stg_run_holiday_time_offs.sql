{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "CREATED_AT_HOLIDAY_TIME_OFFS" AS "Created At"
        ,"END_DATE_HOLIDAY_TIME_OFFS" AS "End Date"
        ,"HOLIDAY_ID_HOLIDAY_TIME_OFFS" AS "Holiday ID"
        ,"HOLIDAY_TIME_OFFS_PRECOG_KEY" AS "Holiday Time Offs Precognition Key"
        ,"ID_HOLIDAY_TIME_OFFS" AS "ID"
        ,"NOTE_HOLIDAY_TIME_OFFS" AS "Note"
        ,"PERSON_ID_HOLIDAY_TIME_OFFS" AS "Person ID"
        ,"PRECOG_DELTA_KEY_HOLIDAY_TIME_OFFS" AS "Precognition Delta Key"
        ,"START_DATE_HOLIDAY_TIME_OFFS" AS "Start Date"
        ,"UPDATED_AT_HOLIDAY_TIME_OFFS" AS "Updated At"
        ,"PRECOG_DELTA_VERSION_HOLIDAY_TIME_OFFS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.HOLIDAY_TIME_OFFS
)

SELECT *
FROM source