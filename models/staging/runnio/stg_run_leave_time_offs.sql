{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "CREATED_AT_LEAVE_TIME_OFFS" AS "Created At"
        ,"END_DATE_LEAVE_TIME_OFFS" AS "End Date"
        ,"ID_LEAVE_TIME_OFFS" AS "ID"
        ,"LEAVE_TIME_OFFS_PRECOG_KEY" AS "Leave Time Offs Precognition Key"
        ,"NOTE_LEAVE_TIME_OFFS" AS "Note"
        ,"PERSON_ID_LEAVE_TIME_OFFS" AS "Person ID"
        ,"PRECOG_DELTA_KEY_LEAVE_TIME_OFFS" AS "Precognition Delta Key"
        ,"START_DATE_LEAVE_TIME_OFFS" AS "Start Date"
        ,"UPDATED_AT_LEAVE_TIME_OFFS" AS "Updated At"
        ,"PRECOG_DELTA_VERSION_LEAVE_TIME_OFFS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.LEAVE_TIME_OFFS
)

SELECT *
FROM source