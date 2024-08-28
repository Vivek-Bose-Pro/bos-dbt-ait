{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "ASSIGNMENTS_PRECOG_KEY" AS "Assignments Precognition Key"
        ,"CREATED_AT_ASSIGNMENTS" AS "Created At"
        ,"END_DATE_ASSIGNMENTS" AS "End Date"
        ,"ID_ASSIGNMENTS" AS "ID"
        ,"IS_ACTIVE_ASSIGNMENTS" AS "Is Active"
        ,"IS_BILLABLE_ASSIGNMENTS" AS "Is Billable"
        ,"IS_NON_WORKING_DAY_ASSIGNMENTS" AS "Is Non-Working Day"
        ,"IS_PLACEHOLDER_ASSIGNMENTS" AS "Is Placeholder"
        ,"IS_TEMPLATE_ASSIGNMENTS" AS "Is Template"
        ,"MINUTES_PER_DAY_ASSIGNMENTS" AS "Minutes Per Day"
        ,"NOTE_ASSIGNMENTS" AS "Note"
        ,"PERSON_ID_ASSIGNMENTS" AS "Person ID"
        ,"PHASE_ID_ASSIGNMENTS" AS "Phase ID"
        ,"PRECOG_DELTA_KEY_ASSIGNMENTS" AS "Precognition Delta Key"
        ,"PROJECT_ID_ASSIGNMENTS" AS "Project ID"
        ,"ROLE_ID_ASSIGNMENTS" AS "Role ID"
        ,"START_DATE_ASSIGNMENTS" AS "Start Date"
        ,"UPDATED_AT_ASSIGNMENTS" AS "Updated At"
        ,"PRECOG_DELTA_VERSION_ASSIGNMENTS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.ASSIGNMENTS
)

SELECT *
FROM source