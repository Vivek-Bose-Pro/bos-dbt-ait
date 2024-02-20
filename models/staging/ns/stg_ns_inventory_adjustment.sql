{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "InternalId" AS "Inventory Adjustment Internal ID"
        ,"Account_InternalId" AS "Account Internal ID"
        ,"Account_Name" AS "Account Name"
        ,"AdjLocation_InternalId" AS "Adjustment Location Internal ID"
        ,"AdjLocation_Name" AS "Adjustment Location Name"
        --,"Class_InternalId" AS "Class Internal ID"
        --,"Class_Name" AS "Class Name"
        ,"CreatedDate" AS "Created Date"
        --,"Customer_InternalId" AS "Customer Internal ID"
        --,"Customer_Name" AS "Customer Name"
        --,"CustomForm_InternalId" AS "Custom Form Internal ID"
        --,"CustomForm_Name" AS "Custom Form Name"
        --,"Department_InternalId" AS "Department Internal ID"
        --,"Department_Name" AS "Department Name"
        ,"EstimatedTotalValue" AS "Estimated Total Value"
        ,"ExternalId" AS "Inventory Adjustment External ID"
        ,"Inventory Adjustment Reason" AS "Inventory Adjustment Reason"
        ,"Inventory Adjustment Reason_InternalId" AS "Inventory Adjustment Reason Internal ID"
        ,"LastModifiedDate" AS "Last Modified Date"
        --,"Location_InternalId" AS "Location Internal ID"
        --,"Location_Name" AS "Location Name"
        ,"Memo" AS "Memo"
        ,"No" AS "No"
        ,"No_InternalId" AS "No Internal ID"
        ,"PostingPeriod_InternalId" AS "Posting Period Internal ID"
        ,"PostingPeriod_Name" AS "Posting Period Name"
        ,"Subsidiary_InternalId" AS "Subsidiary Internal ID"
        ,"Subsidiary_Name" AS "Subsidiary Name"
        ,"TranDate" AS "Transaction Date"
        ,"TranId" AS "Transaction ID"
        ,"Yes" AS "Yes"
        ,"Yes_InternalId" AS "Yes Internal ID"
    FROM BOS_DB.RAW."nssb_InventoryAdjustment"
)

SELECT *
FROM source