{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "CONTRACTS_PRECOG_KEY" AS "Contracts Precognition Key"
        ,"COST_PER_HOUR_CONTRACTS" AS "Cost Per Hour"
        ,"CREATED_AT_CONTRACTS" AS "Created At"
        ,"EMPLOYMENT_TYPE_CONTRACTS" AS "Employment Type"
        ,"END_DATE_CONTRACTS" AS "End Date"
        ,"ID_CONTRACTS" AS "ID"
        ,"JOB_TITLE_CONTRACTS" AS "Job Title"
        ,"MINUTES_PER_DAY_CONTRACTS" AS "Minutes Per Day"
        ,"PERSON_ID_CONTRACTS" AS "Person ID"
        ,"PRECOG_DELTA_KEY_CONTRACTS" AS "Precognition Delta Key"
        ,"ROLE_ID_CONTRACTS" AS "Role ID"
        ,"ROSTERED_DAYS_FRIDAY_CONTRACTS" AS "Rostered Days Friday"
        ,"ROSTERED_DAYS_MONDAY_CONTRACTS" AS "Rostered Days Monday"
        ,"ROSTERED_DAYS_THURSDAY_CONTRACTS" AS "Rostered Days Thursday"
        ,"ROSTERED_DAYS_TUESDAY_CONTRACTS" AS "Rostered Days Tuesday"
        ,"ROSTERED_DAYS_WEDNESDAY_CONTRACTS" AS "Rostered Days Wednesday"
        ,"START_DATE_CONTRACTS" AS "Start Date"
        ,"UPDATED_AT_CONTRACTS" AS "Updated At"
        ,"PRECOG_DELTA_VERSION_CONTRACTS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.CONTRACTS
)

SELECT *
FROM source