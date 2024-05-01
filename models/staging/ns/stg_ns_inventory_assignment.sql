{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "id" AS "ID"
        ,"inventorystatus" AS "Inventory Status"
        ,"quantity" AS "Quantity"
        ,"transaction" AS "Transaction"
    FROM BOS_DB.RAW."nssql_inventoryAssignment"
)

SELECT *
FROM source