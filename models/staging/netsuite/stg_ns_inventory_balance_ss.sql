{{config(schema='STAGING',enabled=false)}}

WITH source AS (
    SELECT
        "Item Id_text" AS "Item ID Text"
        ,"Item Id_value" AS "Item ID Value"
        ,"Location Id_text" AS "Location ID Text"
        ,"Location Id_value" AS "Location ID Value"
        ,"Inventory Status Id_text" AS "Inventory Status ID Text"
        ,"Inventory Status Id_value" AS "Inventory Status ID Value"
        ,"Quantity Available" AS "Quantity Available"
        ,"Quantity On Hand" AS "Quantity On Hand"
        ,"Total Location Available" AS "Total Location Available"
        ,"Total Location Committed" AS "Total Location Committed"
    FROM BOS_DB.RAW."ns_inventory_balance_ss"
)

SELECT *
FROM source