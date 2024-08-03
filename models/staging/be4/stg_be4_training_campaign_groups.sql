{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "GROUP_ID_TRAINING_CAMPAIGNS_GROUPS" AS "Group ID"
        ,"NAME_TRAINING_CAMPAIGNS_GROUPS" AS "Name"
        ,"PRECOG_DELTA_KEY_TRAINING_CAMPAIGNS_GROUPS" AS "Precog Delta Key"
        ,"TRAINING_CAMPAIGNS_GROUPS_PRECOG_KEY" AS "Training Campaigns Groups Precog Key"
        ,"TRAINING_CAMPAIGNS_PRECOG_KEY" AS "Training Campaigns Precog Key"
        ,"PRECOG_DELTA_VERSION_TRAINING_CAMPAIGNS_GROUPS" AS "Precog Delta Version"
    FROM BOS_DB.BOS_KNOW_BE4_BOS.TRAINING_CAMPAIGNS_GROUPS
)

SELECT *
FROM source