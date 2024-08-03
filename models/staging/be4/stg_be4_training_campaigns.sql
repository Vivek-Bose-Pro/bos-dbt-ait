{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "ALLOW_MULTIPLE_ENROLLMENTS_TRAINING_CAMPAIGNS" AS "Allow Multiple Enrollments"
        ,"AUTO_ENROLL_TRAINING_CAMPAIGNS" AS "Auto Enroll"
        ,"CAMPAIGN_ID_TRAINING_CAMPAIGNS" AS "Campaign ID"
        ,"COMPLETION_PERCENTAGE_TRAINING_CAMPAIGNS" AS "Completion Percentage"
        ,"DURATION_TYPE_TRAINING_CAMPAIGNS" AS "Duration Type"
        ,"END_DATE_TRAINING_CAMPAIGNS" AS "End Date"
        ,"NAME_TRAINING_CAMPAIGNS" AS "Name"
        ,"PRECOG_DELTA_KEY_TRAINING_CAMPAIGNS" AS "Precog Delta Key"
        ,"RELATIVE_DURATION_TRAINING_CAMPAIGNS" AS "Relative Duration"
        ,"START_DATE_TRAINING_CAMPAIGNS" AS "Start Date"
        ,"STATUS_TRAINING_CAMPAIGNS" AS "Status"
        ,"TRAINING_CAMPAIGNS_PRECOG_KEY" AS "Training Campaigns Precog Key"
        ,"PRECOG_DELTA_VERSION_TRAINING_CAMPAIGNS" AS "Precog Delta Version"
    FROM BOS_DB.BOS_KNOW_BE4_BOS.TRAINING_CAMPAIGNS
)

SELECT *
FROM source