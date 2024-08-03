{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "PRECOG_DELTA_KEY_TRAINING_POLICIES" AS "Precog Delta Key"
        ,"STATUS_TRAINING_POLICIES" AS "Status"
        ,"TRAINING_POLICIES_PRECOG_KEY" AS "Training Policies Precog Key"
        ,"PRECOG_DELTA_VERSION_TRAINING_POLICIES" AS "Precog Delta Version"
    FROM BOS_DB.BOS_KNOW_BE4_BOS.TRAINING_POLICIES
)

SELECT *
FROM source