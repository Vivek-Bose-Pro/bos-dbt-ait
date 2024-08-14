{{config(schema='STAGING',enabled=false)}}

WITH source AS (
    SELECT
        "APPLICATIONS_ADD_INS_1_PRECOG_KEY" AS "Applications Add-Ins 1 Precog Key"
        ,"APPLICATIONS_ADD_INS_PRECOG_KEY" AS "Applications Add-Ins Precog Key"
        ,"KEY_APPLICATIONS_ADD_INS_1" AS "Key"
        ,"PRECOG_DELTA_KEY_APPLICATIONS_ADD_INS_1" AS "Precog Delta Key"
        ,"VAL_APPLICATIONS_ADD_INS_1" AS "Value"
        ,"PRECOG_DELTA_VERSION_APPLICATIONS_ADD_INS_1" AS "Precog Delta Version"
    FROM BOS_DB.BOS_MICROSOFT_ACTIVE_DIRECTORY_BOS.APPLICATIONS_ADD_INS_1
)

SELECT *
FROM source