{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "InternalId" AS "Product Lists Items Internal ID"
        ,"Created" AS "Created"
        --,"CustomForm_InternalId" AS "Custom Form Internal ID"
        --,"CustomForm_Name" AS "Custom Form Name"
        ,"Description" AS "Description"
        --,"ExternalId" AS "Product Lists Items External ID"
        --,"Id" AS "ID"
        ,"IsInactive" AS "Is Inactive"
        ,"Item" AS "Item"
        ,"Item Options" AS "Item Options"
        ,"Item_InternalId" AS "Item Internal ID"
        ,"LastModified" AS "Last Modified"
        ,"Owner_InternalId" AS "Owner Internal ID"
        ,"Owner_Name" AS "Owner Name"
        ,"Priority" AS "Priority"
        ,"Priority_InternalId" AS "Priority Internal ID"
        ,"Product List" AS "Product List"
        ,"Product List_InternalId" AS "Product List Internal ID"
        ,"Quantity" AS "Quantity"
    FROM BOS_DB.RAW."ns_Product Lists Items"
)

SELECT *
FROM source