{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "Period_InternalId" AS "Period Internal ID"
        ,"Account_InternalId" AS "Account Internal ID"
        ,"ParentItem_InternalId" AS "Parent Item Internal ID"
        ,"Item_InternalId" AS "Item Internal ID"
        ,"Entity_InternalId" AS "Entity Internal ID"
        ,"Department_InternalId" AS "Department Internal ID"
        ,"Class_InternalId" AS "Class Internal ID"
        ,"Location_InternalId" AS "Location Internal ID"
        ,"Subsidiary_InternalId" AS "Subsidiary Internal ID"
        ,"Book_InternalId" AS "Book Internal ID"
        ,"OriginalAmount" AS "Original Amount"
        ,"OriginalCurrency" AS "Original Currency"
        --,"ConvertedAmount" AS "Converted Amount"
        --,"ConvertedCurrency" AS "Converted Currency"
        --,"ConvertToSubsidiary" AS "Convert To Subsidiary"
        --,"ConvertToRateType" AS "Convert To Rate Type"
    FROM BOS_DB.RAW."ns_PostingTransactionSummary"
)

SELECT *
FROM source