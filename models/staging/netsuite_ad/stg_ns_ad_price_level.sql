{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "DISCOUNTPCT" AS "Discount Percentage"
        ,"EXTERNALID" AS "Price Level External ID"
        ,"ID" AS "Price Level Internal ID"
        ,"ISINACTIVE" AS "Is Inactive"
        ,"ISONLINE" AS "Is Online"
        ,"NAME" AS "Price Level"
        ,"LASTMODIFIEDDATE" AS "Last Modified Date"

        /* OLD COLUMNS
        "InternalId" AS "Price Level Internal ID"
        ,"Discountpct" AS "Discount Percentage"
        ,"ExternalId" AS "Price Level External ID"
        ,"IsInactive" AS "Is Inactive"
        ,"IsOnline" AS "Is Online"
        ,"Name" AS "Price Level"
        ,"UpdateExistingPrices" AS "Update Existing Prices"
        */
    FROM BOS_DB.RAW.RIVERY_NS_PRICELEVEL
)

SELECT *
FROM source