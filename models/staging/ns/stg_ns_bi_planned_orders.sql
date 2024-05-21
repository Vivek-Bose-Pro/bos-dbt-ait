{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "Expected Date" AS "Expected Date"
        ,"Status_text" AS "Status Text"
        ,"Status_value" AS "Status Value"
        ,"Item_text" AS "Item Text"
        ,"Item_value" AS "Item Value"
        ,"Location_text" AS "Location Text"
        ,"Location_value" AS "Location Value"
        ,"Source Location_text" AS "Source Location Text"
        ,"Source Location_value" AS "Source Location Value"
        ,"Transaction Type_text" AS "Transaction Type Text"
        ,"Transaction Type_value" AS "Transaction Type Value"
        ,"Is Firmed" AS "Is Firmed"
        ,"Is Released" AS "Is Released"
        ,"SUM_Quantity" AS "Sum Quantity"
    FROM BOS_DB.RAW."ns_bi_planned_orders"
)

SELECT *
FROM source