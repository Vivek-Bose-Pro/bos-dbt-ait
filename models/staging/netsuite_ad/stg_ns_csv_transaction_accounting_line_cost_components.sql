{{config(schema='STAGING',enabled=true,materialized='table')}}

WITH source AS (
    SELECT
        "COMPONENTITEM" AS "Component Item"
        ,"TRANSACTIONLINE" AS "Transaction Line"
        ,"STANDARDCOSTQUANTITY" AS "Standard Cost Quantity"
        ,"TRANSACTIONACCOUNTINGLINE" AS "Transaction Accounting Line"
        ,"STANDARDCOST" AS "Standard Cost"
        ,"TRANSACTION" AS "Transaction"
        ,"COSTCATEGORYID" AS "Cost Category ID"
        ,"ITEMCOSTTYPE" AS "Item Cost Type"
        ,"NAME" AS "Name"
        ,"ACCOUNT" AS "Account"
        ,'2025-02-02' AS "ETL Load Timestamp"
    FROM BOS_DB.RAW.NS_CSV_TRANSACTION_LINE_COST_COMPONENTS
)

SELECT *
FROM source