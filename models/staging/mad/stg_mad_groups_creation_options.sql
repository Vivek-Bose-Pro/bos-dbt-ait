{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "CREATION_OPTIONS_GROUPS_CREATION_OPTIONS" AS "Creation Options"
        ,"GROUPS_CREATION_OPTIONS_PRECOG_KEY" AS "Groups Creation Options Precog Key"
        ,"GROUPS_PRECOG_KEY" AS "Groups Precog Key"
        ,"PRECOG_DELTA_KEY_GROUPS_CREATION_OPTIONS" AS "Precog Delta Key"
        ,"PRECOG_DELTA_VERSION_GROUPS_CREATION_OPTIONS" AS "Precog Delta Version"
    FROM BOS_DB.BOS_MICROSOFT_ACTIVE_DIRECTORY_BOS.GROUPS_CREATION_OPTIONS
)

SELECT *
FROM source