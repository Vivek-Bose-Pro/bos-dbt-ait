{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "ID" AS "ID"
        ,"ISINACTIVE" AS "Is Inactive"
        ,"ISTAXAGENCY" AS "Is Tax Agency"
        ,"LASTMODIFIEDDATE" AS "Last Modified Date"
        ,"NAME" AS "Name"
        ,"EXTERNALID" AS "External ID"

        /*
        "ID_VENDORCATEGORY" AS "ID Vendor Category"
        ,"ISINACTIVE_VENDORCATEGORY" AS "Is Inactive Vendor Category"
        ,"ISTAXAGENCY_VENDORCATEGORY" AS "Is Tax Agency Vendor Category"
        ,"LASTMODIFIEDDATE_VENDORCATEGORY" AS "Last Modified Date Vendor Category"
        ,"NAME_VENDORCATEGORY" AS "Category"
        ,"PRECOG_DELTA_KEY_VENDORCATEGORY" AS "PreCog Delta Key Vendor Category"
        ,"PRECOG_DELTA_VERSION_VENDORCATEGORY" AS "PreCog Delta Version Vendor Category"
        ,"VENDORCATEGORY_PRECOG_KEY" AS "Vendor Category PreCog Key"
        */
    FROM BOS_DB.RAW.RIVERY_NS_VENDORCATEGORY
)

SELECT *
FROM source
