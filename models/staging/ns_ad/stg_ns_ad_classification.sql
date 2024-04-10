{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
            "CLASSIFICATION_PRECOG_KEY" AS "Classification Precog Key"
            ,"CUSTRECORD_MHI_NSPB_ALIAS_CLASSIFICATION" AS "Custrecord Mhi Nspb Alias Classification"
            ,"EXTERNALID_CLASSIFICATION" AS "External ID Classification"
            ,"FULLNAME_CLASSIFICATION" AS "Full Name Classification"
            ,"ID_CLASSIFICATION" AS "ID Classification"
            ,"INCLUDECHILDREN_CLASSIFICATION" AS "Include Children Classification"
            ,"ISINACTIVE_CLASSIFICATION" AS "Is Inactive Classification"
            ,"LASTMODIFIEDDATE_CLASSIFICATION" AS "Last Modified Date Classification"
            ,"NAME_CLASSIFICATION" AS "Name Classification"
            ,"PARENT_CLASSIFICATION" AS "Parent Classification"
            ,"PRECOG_DELTA_KEY_CLASSIFICATION" AS "Precog Delta Key Classification"
            ,"PRECOG_DELTA_VERSION_CLASSIFICATION" AS "Precog Delta Version Classification"
            ,"SUBSIDIARY_CLASSIFICATION" AS "Subsidiary Classification"
    FROM BOS_DB.BOS_NET_SUITE_SUITE_ANALYTICS_CONNECT_9101344.CLASSIFICATION
)

SELECT *
FROM source
