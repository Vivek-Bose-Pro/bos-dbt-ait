{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "GROUPS_PRECOG_KEY" AS "Groups Precog Key"
        ,"GROUPS_RES_BEHAVIOR_OPTIONS_PRECOG_KEY" AS "Groups Res Behavior Options Precog Key"
        ,"PRECOG_DELTA_KEY_GROUPS_RES_BEHAVIOR_OPTIONS" AS "Precog Delta Key"
        ,"RES_BEHAVIOR_OPTIONS_GROUPS_RES_BEHAVIOR_OPTIONS" AS "Res Behavior Options"
        ,"PRECOG_DELTA_VERSION_GROUPS_RES_BEHAVIOR_OPTIONS" AS "Precog Delta Version"
    FROM BOS_DB.BOS_MICROSOFT_ACTIVE_DIRECTORY_BOS.GROUPS_RES_BEHAVIOR_OPTIONS
)

SELECT *
FROM source