{{config(schema='STAGING',enabled=true,materialized='incremental',tags=["once_daily"])}}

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
        ,"ETL_LOAD_TIMESTAMP" AS "ETL Load Timestamp"
    FROM BOS_DB.RAW.RIVERY_NS_TRANSACTION_ACCCOUNTING_LINE_COST_COMPONENTS_DAILY
)

SELECT *
FROM source