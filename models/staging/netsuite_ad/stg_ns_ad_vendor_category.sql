{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "ID_VENDORCATEGORY" AS "ID Vendor Category"
        ,"ISINACTIVE_VENDORCATEGORY" AS "Is Inactive Vendor Category"
        ,"ISTAXAGENCY_VENDORCATEGORY" AS "Is Tax Agency Vendor Category"
        ,"LASTMODIFIEDDATE_VENDORCATEGORY" AS "Last Modified Date Vendor Category"
        ,"NAME_VENDORCATEGORY" AS "Name Vendor Category"
        ,"PRECOG_DELTA_KEY_VENDORCATEGORY" AS "PreCog Delta Key Vendor Category"
        ,"PRECOG_DELTA_VERSION_VENDORCATEGORY" AS "PreCog Delta Version Vendor Category"
        ,"VENDORCATEGORY_PRECOG_KEY" AS "Vendor Category PreCog Key"
    FROM BOS_DB.BOS_NET_SUITE_SUITE_ANALYTICS_CONNECT_9101344.VENDORCATEGORY
)

SELECT *
FROM source
