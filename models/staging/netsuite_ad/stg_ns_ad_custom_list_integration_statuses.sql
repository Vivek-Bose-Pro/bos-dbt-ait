{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "CREATED" AS "Created"
        ,"EXTERNALID" AS "External ID"
        ,"ID" AS "ID"
        ,"ISINACTIVE" AS "Is Inactive"
        ,"LASTMODIFIED" AS "Last Modified"
        ,"NAME" AS "Name"
        ,"RECORDID" AS "Record ID"
        ,"SCRIPTID" AS "Script ID"
    FROM BOS_DB.RAW.RIVERY_NS_CUSTOMLISTINTEGRATIONSTATUSES
)

SELECT *
FROM source