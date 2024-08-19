{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "GROUP_TYPES_GROUPS_GROUP_TYPES" AS "Group Types"
        ,"GROUPS_GROUP_TYPES_PRECOG_KEY" AS "Groups Group Types Precog Key"
        ,"GROUPS_PRECOG_KEY" AS "Groups Precog Key"
        ,"PRECOG_DELTA_KEY_GROUPS_GROUP_TYPES" AS "Precog Delta Key"
        ,"PRECOG_DELTA_VERSION_GROUPS_GROUP_TYPES" AS "Precog Delta Version"
    FROM BOS_DB.BOS_MICROSOFT_ACTIVE_DIRECTORY_BOS.GROUPS_GROUP_TYPES
)

SELECT *
FROM source