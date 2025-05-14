{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "EXTERNALID" AS "External ID"
        ,"ID" AS "Internal ID"
        ,"ISINACTIVE" AS "Is Inactive"
        ,"NAME" AS "Name"
        ,"OWNER" AS "Owner Name"
        ,"PARENT" AS "Parent Name"
        ,"CUSTRECORD_MHI_PLAN_REGION_L1" AS "Parent Level 1"
        ,"CUSTRECORD_MHI_PLAN_REGION_L2" AS "Parent Level 2"
        ,"ABBREVIATION" AS "Abbreviation"
        ,"CREATED" AS "Created"
        ,"LASTMODIFIED" AS "Last Modified"
        ,"LASTMODIFIEDBY" AS "Last Modified By"
        ,"RECORDID" AS "Record ID"
        ,"SCRIPTID" AS "Script ID"
    FROM BOS_DB.RAW.RIVERY_NS_CUSTOMRECORD_CSEG_BPRO_REGION
)

SELECT *
FROM source