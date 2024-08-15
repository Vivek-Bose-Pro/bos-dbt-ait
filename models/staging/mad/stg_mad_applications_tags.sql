{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "APPLICATIONS_PRECOG_KEY" AS "Applications Precog Key"
        ,"APPLICATIONS_TAGS_PRECOG_KEY" AS "Applications Tags Precog Key"
        ,"PRECOG_DELTA_KEY_APPLICATIONS_TAGS" AS "Precog Delta Key"
        ,"TAGS_APPLICATIONS_TAGS" AS "Tags"
        ,"PRECOG_DELTA_VERSION_APPLICATIONS_TAGS" AS "Precog Delta Version"
    FROM BOS_DB.BOS_MICROSOFT_ACTIVE_DIRECTORY_BOS.APPLICATIONS_TAGS
)

SELECT *
FROM source