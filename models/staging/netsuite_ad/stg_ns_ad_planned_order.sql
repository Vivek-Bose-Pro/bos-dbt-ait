{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        ENDDATE AS "End Date"
        ,EXTERNALID AS "External ID"
        ,FIRMED AS "Firmed"
        ,ID AS "Internal ID"
        ,ITEM AS "Item"
        ,ITEMLOCATION AS "Item Location"
        ,LOCATION AS "Location"
        ,MEMO AS "Memo"
        ,PLANNEDORDERSTATUS AS "Planned Order Status"
        ,PLANNINGENGINEITEMLOCATION AS "Planning Engine Item Location"
        ,PLANNINGITEMLOCATION AS "Planning Item Location"
        ,PLANNINGORDERTYPE AS "Planning Order Type"
        ,QUANTITY AS "Quantity"
        ,RELEASED AS "Released"
        ,SOURCEITEMLOCATION AS "Source Item Location"
        ,SOURCELOCATION AS "Source Location"
        ,SOURCEPLANNINGENGINEITEMLOCATION AS "Source Planning Engine Item Location"
        ,SOURCEPLANNINGITEMLOCATION AS "Source Planning Item Location"
        ,STARTDATE AS "Start Date"
        ,SUPPLYPLANDEFINITION AS "Supply Plan Definition"
        ,SUPPLYPLANNINGRUN AS "Supply Planning Run"
        ,TRANSACTIONCREATED AS "Transaction Created"
        ,TRANSACTIONLINECREATED AS "Transaction Line Created"
        ,TRANSACTIONTYPE AS "Transaction Type"
    FROM BOS_DB.RAW.RIVERY_NS_PLANNEDORDER
)

SELECT *
FROM source