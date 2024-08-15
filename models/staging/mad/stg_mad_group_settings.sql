{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "DISPLAY_NAME_GROUP_SETTINGS" AS "Display Name"
        ,"GROUP_SETTINGS_PRECOG_KEY" AS "Group Settings Precog Key"
        ,"ID_GROUP_SETTINGS" AS "ID"
        ,"PRECOG_DELTA_KEY_GROUP_SETTINGS" AS "Precog Delta Key"
        ,"TEMPLATE_ID_GROUP_SETTINGS" AS "Template ID"
        ,"PRECOG_DELTA_VERSION_GROUP_SETTINGS" AS "Precog Delta Version"
    FROM BOS_DB.BOS_MICROSOFT_ACTIVE_DIRECTORY_BOS.GROUP_SETTINGS
)

SELECT *
FROM source