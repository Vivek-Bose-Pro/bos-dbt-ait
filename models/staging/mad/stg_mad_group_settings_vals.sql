{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "GROUP_SETTINGS_PRECOG_KEY" AS "Group Settings Precog Key"
        ,"GROUP_SETTINGS_VALS_PRECOG_KEY" AS "Group Settings Values Precog Key"
        ,"NAME_GROUP_SETTINGS_VALS" AS "Name"
        ,"PRECOG_DELTA_KEY_GROUP_SETTINGS_VALS" AS "Precog Delta Key"
        ,"VAL_GROUP_SETTINGS_VALS" AS "Value"
        ,"PRECOG_DELTA_VERSION_GROUP_SETTINGS_VALS" AS "Precog Delta Version"
    FROM BOS_DB.BOS_MICROSOFT_ACTIVE_DIRECTORY_BOS.GROUP_SETTINGS_VALS
)

SELECT *
FROM source