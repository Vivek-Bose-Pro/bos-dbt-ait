{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "accountingbook" AS "Accounting Book"
        ,"amount" AS "Amount"
        ,"componentitem" AS "Component Item"
        ,"costcategory" AS "Cost Category"
        ,"standardcost" AS "Standard Cost"
        ,"standardcostquantity" AS "Standard Cost Quantity"
        ,TO_NUMBER("transaction") AS "Transaction"
        ,"transactionaccountingline" AS "Transaction Accounting Line"
        ,"transactionline" AS "Transaction Line"
    FROM BOS_DB.RAW."nssql_TransactionAccountingLineCostComponent"
)

SELECT *
FROM source
