{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "ACCOUNTINGBOOK" AS "Accounting Book"
        ,"AMOUNT" AS "Amount"
        ,"COMPONENTITEM" AS "Component Item"
        ,"COSTCATEGORY" AS "Cost Category"
        ,"STANDARDCOST" AS "Standard Cost"
        ,"STANDARDCOSTQUANTITY" AS "Standard Cost Quantity"
        ,TO_NUMBER("TRANSACTION") AS "Transaction"
        ,"TRANSACTIONACCOUNTINGLINE" AS "Transaction Accounting Line"
        ,"TRANSACTIONLINE" AS "Transaction Line"

        /*
        "accountingbook" AS "Accounting Book"
        ,"amount" AS "Amount"
        ,"componentitem" AS "Component Item"
        ,"costcategory" AS "Cost Category"
        ,"standardcost" AS "Standard Cost"
        ,"standardcostquantity" AS "Standard Cost Quantity"
        ,TO_NUMBER("transaction") AS "Transaction"
        ,"transactionaccountingline" AS "Transaction Accounting Line"
        ,"transactionline" AS "Transaction Line"
        */
    FROM BOS_DB.RAW.RIVERY_NS_TRANSACTIONACCOUNTINGLINECOSTCOMPONENT
)

SELECT *
FROM source
