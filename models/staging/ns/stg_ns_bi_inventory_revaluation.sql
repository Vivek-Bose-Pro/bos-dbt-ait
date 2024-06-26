{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "Item_text" AS "Item Text"
        ,"Item_value" AS "Item Value"
        ,"Date" AS "Date"
        ,"Type_text" AS "Type Text"
        ,"Type_value" AS "Type Value"
        ,"Document Number" AS "Document Number"
        ,"Account_text" AS "Account Text"
        ,"Account_value" AS "Account Value"
        ,"Location_text" AS "Location Text"
        ,"Location_value" AS "Location Value"
        ,"Order Type_text" AS "Order Type Text"
        ,"Order Type_value" AS "Order Type Value"
        ,"Cost Component Category" AS "Cost Component Category"
        ,"Cost Component Item" AS "Cost Component Item"
        ,"Cost Component Quantity" AS "Cost Component Quantity"
        ,"Cost Component Standard Cost" AS "Cost Component Standard Cost"
        ,"External ID_text" AS "External ID Text"
        ,"External ID_value" AS "External ID Value"
    FROM BOS_DB.RAW."ns_bi_inventory_revaluation"
)

SELECT *
FROM source