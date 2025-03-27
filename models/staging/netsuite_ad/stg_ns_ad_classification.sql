{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "CUSTRECORD_MHI_NSPB_ALIAS" AS "NSPB Alias"
        ,"EXTERNALID" AS "External ID"
        ,"FULLNAME" AS "Full Name"
        ,"ID" AS "ID"
        ,"INCLUDECHILDREN" AS "Include Children"
        ,"ISINACTIVE" AS "Is Inactive"
        ,"LASTMODIFIEDDATE" AS "Last Modified Date"
        ,"NAME" AS "Name"
        ,"PARENT" AS "Parent"
        ,"SUBSIDIARY" AS "Subsidiary"

        -- New Columns
        ,"CUSTRECORD_LMRY_CLASS_CODE" AS "Custrecord Lmry Class Code"
        ,"CUSTRECORD_NSPBCS_CLASS_PLANNING_CAT" AS "Custrecord NSPBCS Class Planning Category"

        /*
        "CLASSIFICATION_PRECOG_KEY" AS "Classification Precog Key"
        ,"CUSTRECORD_MHI_NSPB_ALIAS_CLASSIFICATION" AS "NSPB Alias"
        ,"EXTERNALID_CLASSIFICATION" AS "External ID"
        ,"FULLNAME_CLASSIFICATION" AS "Full Name"
        ,"ID_CLASSIFICATION" AS "ID"
        ,"INCLUDECHILDREN_CLASSIFICATION" AS "Include Children"
        ,"ISINACTIVE_CLASSIFICATION" AS "Is Inactive"
        ,"LASTMODIFIEDDATE_CLASSIFICATION" AS "Last Modified Date"
        ,"NAME_CLASSIFICATION" AS "Name"
        ,"PARENT_CLASSIFICATION" AS "Parent"
        ,"PRECOG_DELTA_KEY_CLASSIFICATION" AS "Precog Delta Key"
        ,"PRECOG_DELTA_VERSION_CLASSIFICATION" AS "Precog Delta Version"
        ,"SUBSIDIARY_CLASSIFICATION" AS "Subsidiary"
        */
    FROM BOS_DB.RAW.RIVERY_NS_CLASSIFICATION
)

SELECT *
FROM source
