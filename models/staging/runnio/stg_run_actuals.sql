{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "ACTUALS_PRECOG_KEY" AS "Actuals Precognition Key"
        ,"BILLABLE_MINUTES_ACTUALS" AS "Billable Minutes"
        ,"CREATED_AT_ACTUALS" AS "Created At"
        ,"DATE_ACTUALS" AS "Date"
        ,"ID_ACTUALS" AS "ID"
        ,"NONBILLABLE_MINUTES_ACTUALS" AS "Nonbillable Minutes"
        ,"NONBILLABLE_NOTE_ACTUALS" AS "Nonbillable Note"
        ,"PERSON_ID_ACTUALS" AS "Person ID"
        ,"PHASE_ID_ACTUALS" AS "Phase ID"
        ,"PRECOG_DELTA_KEY_ACTUALS" AS "Precognition Delta Key"
        ,"PROJECT_ID_ACTUALS" AS "Project ID"
        ,"ROLE_ID_ACTUALS" AS "Role ID"
        ,"UPDATED_AT_ACTUALS" AS "Updated At"
        ,"PRECOG_DELTA_VERSION_ACTUALS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.ACTUALS
)

SELECT *
FROM source