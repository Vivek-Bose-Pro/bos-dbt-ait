{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "ACTIVE_USERS_ALIASES_PRECOG_KEY" AS "Active Users Aliases Precog Key"
        ,"ACTIVE_USERS_PRECOG_KEY" AS "Active Users Precog Key"
        ,"ALIASES_ACTIVE_USERS_ALIASES" AS "Aliases"
        ,"PRECOG_DELTA_KEY_ACTIVE_USERS_ALIASES" AS "Precog Delta Key"
        ,"PRECOG_DELTA_VERSION_ACTIVE_USERS_ALIASES" AS "Precog Delta Version"
    FROM BOS_DB.BOS_KNOW_BE4_BOS.ACTIVE_USERS_ALIASES
)

SELECT *
FROM source