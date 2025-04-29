{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        ACCOUNT AS "Account"
        ,ACTION AS "Action"
        ,AMOUNT AS "Amount"
        ,CUSTOMTYPE AS "Custom Type"
        ,DATETIME AS "Date Time"
        ,DOCUMENTNUMBER AS "Document Number"
        ,ENTITY AS "Entity"
        ,INTERNALID AS "Internal ID"
        ,STATUS AS "Status"
        ,TRANSACTION AS "Transaction"
        ,TRANSACTIONDATE AS "Transaction Date"
        ,TRANSACTIONNUMBER AS "Transaction Number"
        ,TYPE AS "Type"
        ,USERNAME AS "Username"
        ,VERSION AS "Version"
    FROM BOS_DB.RAW.RIVERY_NS_TRANSACTIONHISTORY
)

SELECT *
FROM source