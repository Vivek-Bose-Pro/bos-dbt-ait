{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "InternalId" AS "Price Updates Internal ID"
        --,"Customer" AS "Customer"
        --,"Customer Group" AS "Customer Group"
        --,"Customer Group_InternalId" AS "Customer Group Internal ID"
        --,"Customer_InternalId" AS "Customer Internal ID"
        --,"CustomForm_InternalId" AS "Custom Form Internal ID"
        --,"CustomForm_Name" AS "Custom Form Name"
        --,"End Date" AS "End Date"
        ,"ExternalId" AS "Price Updates External ID"
        --,"IsInactive" AS "Is Inactive"
        ,"Item" AS "Item"
        --,"Item Category" AS "Item Category"
        --,"Item Category_InternalId" AS "Item Category Internal ID"
        ,"Item_InternalId" AS "Item Internal ID"
        ,"Number of Unprocessed Items or Customers" AS "Number of Unprocessed Items or Customers"
        ,"Owner_InternalId" AS "Owner Internal ID"
        ,"Owner_Name" AS "Owner Name"
        ,"Permanent Price Change" AS "Permanent Price Change"
        ,"Start Date" AS "Start Date"
        ,"Status" AS "Status"
        ,"Status_InternalId" AS "Status Internal ID"
        --,"Test Mode" AS "Test Mode"
        ,"Update Type" AS "Update Type"
        ,"Update Type_InternalId" AS "Update Type Internal ID"
    FROM BOS_DB.RAW."nssb_Price Update"
)

SELECT *
FROM source