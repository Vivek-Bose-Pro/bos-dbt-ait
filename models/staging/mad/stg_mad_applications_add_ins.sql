{{config(schema='STAGING',enabled=false)}}

WITH source AS (
    SELECT
        "APPLICATIONS_ADD_INS_PRECOG_KEY" AS "Applications Add-Ins Precog Key"
        ,"APPLICATIONS_PRECOG_KEY" AS "Applications Precog Key"
        ,"ID_APPLICATIONS_ADD_INS" AS "ID"
        ,"PRECOG_DELTA_KEY_APPLICATIONS_ADD_INS" AS "Precog Delta Key"
        ,"TYPE_APPLICATIONS_ADD_INS" AS "Type"
        ,"PRECOG_DELTA_VERSION_APPLICATIONS_ADD_INS" AS "Precog Delta Version"
    FROM BOS_DB.BOS_MICROSOFT_ACTIVE_DIRECTORY_BOS.APPLICATIONS_ADD_INS
)

SELECT *
FROM source