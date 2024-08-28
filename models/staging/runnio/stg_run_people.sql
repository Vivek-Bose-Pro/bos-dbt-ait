{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "CREATED_AT_PEOPLE" AS "Created At"
        ,"EMAIL_PEOPLE" AS "Email"
        ,"FIRST_NAME_PEOPLE" AS "First Name"
        ,"HOLIDAYS_GROUP_ID_PEOPLE" AS "Holidays Group ID"
        ,"ID_PEOPLE" AS "ID"
        ,"IS_ARCHIVED_PEOPLE" AS "Is Archived"
        ,"LAST_NAME_PEOPLE" AS "Last Name"
        ,"PEOPLE_PRECOG_KEY" AS "People Precognition Key"
        ,"PRECOG_DELTA_KEY_PEOPLE" AS "Precognition Delta Key"
        ,"UPDATED_AT_PEOPLE" AS "Updated At"
        ,"PRECOG_DELTA_VERSION_PEOPLE" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.PEOPLE
)

SELECT *
FROM source