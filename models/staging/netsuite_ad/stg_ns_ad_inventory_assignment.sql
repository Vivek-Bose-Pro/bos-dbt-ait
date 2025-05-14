{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        ID AS "ID"
        ,INVENTORYSTATUS AS "Inventory Status"
        ,QUANTITY AS "Quantity"
        ,TRANSACTION AS "Transaction"

        -- New Columns
        ,PACKCARTON AS "Pack Carton"
        ,PICKCARTON AS "Pick Carton"
        ,QUANTITYSTAGED AS "Quantity Staged"
        ,TRANSACTIONLINE AS "Transaction Line"

        /*
        "id" AS "ID"
        ,"inventorystatus" AS "Inventory Status"
        ,"quantity" AS "Quantity"
        ,"transaction" AS "Transaction"
        */
    FROM BOS_DB.RAW.RIVERY_NS_INVENTORYASSIGNMENT
)

SELECT *
FROM source