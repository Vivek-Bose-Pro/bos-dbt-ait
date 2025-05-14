{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "EXTERNALID" AS "External ID"
        ,"ID" AS "ID"
        ,"ISINACTIVE" AS "Is Inactive"
        ,"LASTMODIFIEDDATE" AS "Last Modified Date"
        ,"NAME" AS "Name"
        ,"PARENT" AS "Parent"
    FROM BOS_DB.RAW.RIVERY_NS_CUSTOMERCATEGORY
)

SELECT *
FROM source