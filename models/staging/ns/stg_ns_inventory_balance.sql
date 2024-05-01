{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "item" AS "Item"
        ,"quantityavailable" AS "Quantity Available"
        ,"committedqtyperlocation" AS "Committed Quantity Per Location"
        ,"committedqtyperseriallotnumber" AS "Committed Quantity Per Serial Lot Number"
        ,"committedqtyperseriallotnumberlocation" AS "Committed Quantity Per Serial Lot Number Location"
        ,"inventorystatus" AS "Inventory Status"
        ,"location" AS "Location"
        ,"quantityonhand" AS "Quantity On Hand"
        ,"quantitypicked" AS "Quantity Picked"
    FROM BOS_DB.RAW."nssql_InventoryBalance"
)

SELECT *
FROM source