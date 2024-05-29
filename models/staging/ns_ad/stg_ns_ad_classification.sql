{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
            "CLASSIFICATION_PRECOG_KEY" AS "Classification Precog Key"
            ,"CUSTRECORD_MHI_NSPB_ALIAS_CLASSIFICATION" AS "NSPB Alias"
            ,"EXTERNALID_CLASSIFICATION" AS "External ID"
            ,"FULLNAME_CLASSIFICATION" AS "Full Name"
            ,"ID_CLASSIFICATION" AS "ID Classification"
            ,"INCLUDECHILDREN_CLASSIFICATION" AS "Include Children"
            ,"ISINACTIVE_CLASSIFICATION" AS "Is Inactive"
            ,"LASTMODIFIEDDATE_CLASSIFICATION" AS "Last Modified Date"
            ,"NAME_CLASSIFICATION" AS "Name"
            ,"PARENT_CLASSIFICATION" AS "Parent"
            ,"PRECOG_DELTA_KEY_CLASSIFICATION" AS "Precog Delta Key"
            ,"PRECOG_DELTA_VERSION_CLASSIFICATION" AS "Precog Delta Version"
            ,"SUBSIDIARY_CLASSIFICATION" AS "Subsidiary"
    FROM BOS_DB.BOS_NET_SUITE_SUITE_ANALYTICS_CONNECT_9101344.CLASSIFICATION
)

SELECT *
FROM source
