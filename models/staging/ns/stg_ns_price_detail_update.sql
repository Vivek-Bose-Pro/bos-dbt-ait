{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "InternalId" AS "Price Detail Update Internal ID"
        --,"Category Price % Increase" AS "Category Price Percentage Increase"
        --,"Currencies Allowed" AS "Currencies Allowed"
        ,"Currency" AS "Currency"
        ,"Currency_InternalId" AS "Currency Internal ID"
        --,"Customer" AS "Customer"
        --,"Customer Group" AS "Customer Group"
        --,"Customer Group_InternalId" AS "Customer Group Internal ID"
        --,"Customer_InternalId" AS "Customer Internal ID"
        --,"CustomForm_InternalId" AS "Custom Form Internal ID"
        --,"CustomForm_Name" AS "Custom Form Name"
        ,"ExternalId" AS "Price Detail Update External ID"
        --,"IsInactive" AS "Is Inactive"
        ,"Item" AS "Item"
        --,"Item Category" AS "Item Category"
        --,"Item Category_InternalId" AS "Item Category Internal ID"
        ,"Item_InternalId" AS "Item Internal ID"
        ,"Modified Price" AS "Modified Price"
        ,"Original Price" AS "Original Price"
        ,"Owner_InternalId" AS "Owner Internal ID"
        ,"Owner_Name" AS "Owner Name"
        ,"Permanent Price Change" AS "Permanent Price Change"
        ,"Price Level" AS "Price Level"
        ,"Price Level_InternalId" AS "Price Level Internal ID"
        ,"Price Update ID" AS "Price Update ID"
        ,"Price Update ID_InternalId" AS "Price Update ID Internal ID"
        ,"Price Update Type" AS "Price Update Type"
        ,"Price Update Type_InternalId" AS "Price Update Type Internal ID"
        ,"Quantity Pricing Level" AS "Quantity Pricing Level"
        ,"Round to .00" AS "Round to .00"
        ,"Round to .99" AS "Round to .99"
        ,"Status" AS "Status"
        ,"Status_InternalId" AS "Status Internal ID"
    FROM BOS_DB.RAW."nssb_Price Detail Update"
)

SELECT *
FROM source