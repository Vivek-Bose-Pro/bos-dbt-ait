{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        ITEM AS "Item"
        ,QUANTITYAVAILABLE AS "Quantity Available"
        ,COMMITTEDQTYPERLOCATION AS "Committed Quantity Per Location"
        ,COMMITTEDQTYPERSERIALLOTNUMBER AS "Committed Quantity Per Serial Lot Number"
        ,COMMITTEDQTYPERSERIALLOTNUMBERLOCATION AS "Committed Quantity Per Serial Lot Number Location"
        ,INVENTORYSTATUS AS "Inventory Status"
        ,LOCATION AS "Location"
        ,QUANTITYONHAND AS "Quantity On Hand"
        ,QUANTITYPICKED AS "Quantity Picked"

        -- New Columns
        ,CREATEDDATE AS "Created Date"
        ,LASTMODIFIEDDATE AS "Last Modified Date"

        /*
        "item" AS "Item"
        ,"quantityavailable" AS "Quantity Available"
        ,"committedqtyperlocation" AS "Committed Quantity Per Location"
        ,"committedqtyperseriallotnumber" AS "Committed Quantity Per Serial Lot Number"
        ,"committedqtyperseriallotnumberlocation" AS "Committed Quantity Per Serial Lot Number Location"
        ,"inventorystatus" AS "Inventory Status"
        ,"location" AS "Location"
        ,"quantityonhand" AS "Quantity On Hand"
        ,"quantitypicked" AS "Quantity Picked"
        */
    FROM BOS_DB.RAW.RIVERY_NS_INVENTORYBALANCE
)

SELECT *
FROM source