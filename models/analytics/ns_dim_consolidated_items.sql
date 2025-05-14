{{config(enabled=false)}}

WITH consolidated_items AS (

    SELECT
        'ASSEMBLY_ITEM' AS "Source Table"
        ,"Assembly Item Internal ID" AS "Internal ID"
        ,"Asset Account Internal ID"
        ,"Asset Account Name"
        ,"Display Name"
        ,null AS "Item Subtype"
        ,'Assembly' AS "Item Type"
        ,"Item ID"
        ,"Class Internal ID"
        ,"Class Name"
        ,"Is Inactive"
        ,NULL AS "Cost"
        ,"Cost Category Internal ID"
        ,"Cost Category Name"
        ,"Last Purchase Price"
        ,"Consumption Unit Internal ID"
        ,"Consumption Unit Name"
        ,"Sale Unit Internal ID"
        ,"Sale Unit Name"
        ,"Units Type Internal ID"
        ,"Units Type Name"
        ,"Producer"
        ,"Tax Schedule Internal ID"
        ,"Tax Schedule Name"
    FROM {{ref('stg_ns_assembly_item')}}

    UNION ALL

    SELECT
        'DISCOUNT_ITEM' AS "Source Table"
        ,"Discount Item Internal ID" AS "Internal ID"
        ,"Account Internal ID" AS "Asset Account Internal ID"
        ,"Account Name" AS "Asset Account Name"
        ,"Display Name"
        ,null AS "Item Subtype"
        ,'Discount' AS "Item Type"
        ,"Item ID"
        ,"Class Internal ID"
        ,"Class Name"
        ,"Is Inactive"
        ,NULL AS "Cost"
        ,NULL AS "Cost Category Internal ID"
        ,NULL AS "Cost Category Name"
        ,NULL AS "Last Purchase Price"
        ,NULL AS "Consumption Unit Internal ID"
        ,NULL AS "Consumption Unit Name"
        ,NULL AS "Sale Unit Internal ID"
        ,NULL AS "Sale Unit Name"
        ,NULL AS "Units Type Internal ID"
        ,NULL AS "Units Type Name"
        ,NULL AS "Producer"
        ,"Tax Schedule Internal ID"
        ,"Tax Schedule Name"
    FROM {{ref('stg_ns_discount_item')}}

    UNION ALL

    SELECT
        'MARKUP_ITEM' AS "Source Table"
        ,"Markup Item Internal ID" AS "Internal ID"
        ,"Account Internal ID" AS "Asset Account Internal ID"
        ,"Account Name" AS "Asset Account Name"
        ,"Display Name"
        ,null AS "Item Subtype"
        ,'Markup' AS "Item Type"
        ,"Item ID"
        ,"Class Internal ID"
        ,"Class Name"
        ,"Is Inactive"
        ,NULL AS "Cost"
        ,NULL AS "Cost Category Internal ID"
        ,NULL AS "Cost Category Name"
        ,NULL AS "Last Purchase Price"
        ,NULL AS "Consumption Unit Internal ID"
        ,NULL AS "Consumption Unit Name"
        ,NULL AS "Sale Unit Internal ID"
        ,NULL AS "Sale Unit Name"
        ,NULL AS "Units Type Internal ID"
        ,NULL AS "Units Type Name"
        ,NULL AS "Producer"
        ,"Tax Schedule Internal ID"
        ,"Tax Schedule Name"
    FROM {{ref('stg_ns_markup_item')}}

    UNION ALL

    SELECT
        'INVENTORY_ITEM' as "Source Table"
        ,"Inventory Item Internal ID" AS "Internal ID"
        ,"Asset Account Internal ID"
        ,"Asset Account Name"
        ,"Display Name"
        ,null AS "Item Subtype"
        ,'Inventory Item' AS "Item Type"
        ,"Item ID"
        ,"Class Internal ID"
        ,"Class Name"
        ,"Is Inactive"
        ,"Cost"
        ,"Cost Category Internal ID"
        ,"Cost Category Name"
        ,"Last Purchase Price"
        ,"Consumption Unit Internal ID"
        ,"Consumption Unit Name"
        ,"Sale Unit Internal ID"
        ,"Sale Unit Name"
        ,"Units Type Internal ID"
        ,"Units Type Name"
        ,"Producer"
        ,"Tax Schedule Internal ID"
        ,"Tax Schedule Name"
    FROM {{ref('stg_ns_inventory_item')}}

    UNION ALL

    SELECT
        'NONINVENTORY_SALE_ITEM' as "Source Table"
        ,"Noninventory Sale Item Internal ID" AS "Internal ID"
        ,NULL AS "Asset Account Internal ID"
        ,NULL AS "Asset Account Name"
        ,"Display Name"
        ,'For Sale' AS "Item Subtype"
        ,'Non-inventory Item' AS "Item Type"
        ,"Item ID"
        ,"Class Internal ID"
        ,"Class Name"
        ,"Is Inactive"
        ,NULL AS "Cost"
        ,"Cost Category Internal ID"
        ,"Cost Category Name"
        ,NULL AS "Last Purchase Price"
        ,"Consumption Unit Internal ID"
        ,"Consumption Unit Name"
        ,"Sale Unit Internal ID"
        ,"Sale Unit Name"
        ,"Units Type Internal ID"
        ,"Units Type Name"
        ,"Producer"
        ,"Tax Schedule Internal ID"
        ,"Tax Schedule Name"
    FROM {{ref('stg_ns_noninventory_sale_item')}}
  
    UNION ALL

    SELECT
        'NONINVENTORY_PURCHASE_ITEM' as "Source Table"
        ,"Noninventory Purchase Item Internal ID" AS "Internal ID"
        ,NULL AS "Asset Account Internal ID"
        ,NULL AS "Asset Account Name"
        ,"Display Name"
        ,'For Purchase' AS "Item Subtype"
        ,'Non-inventory Item' AS "Item Type"
        ,"Item ID"
        ,"Class Internal ID"
        ,"Class Name"
        ,"Is Inactive"
        ,NULL AS "Cost"
        ,"Cost Category Internal ID"
        ,"Cost Category Name"
        ,NULL AS "Last Purchase Price"
        ,"Consumption Unit Internal ID"
        ,"Consumption Unit Name"
        ,NULL AS "Sale Unit Internal ID"
        ,NULL AS "Sale Unit Name"
        ,"Units Type Internal ID"
        ,"Units Type Name"
        ,NULL AS "Producer"
        ,"Tax Schedule Internal ID"
        ,"Tax Schedule Name"
    FROM {{ref('stg_ns_noninventory_purchase_item')}}

    UNION ALL

    SELECT
        'OTHER_CHARGE_PURCHASE_ITEM' as "Source Table"
        ,"Other Charge Purchase Item Internal ID" AS "Internal ID"
        ,NULL AS "Asset Account Internal ID"
        ,NULL AS "Asset Account Name"
        ,"Display Name"
        ,'For Purchase' AS "Item Subtype"
        ,'Other Charge' AS "Item Type"
        ,"Item ID"
        ,"Class Internal ID"
        ,"Class Name"
        ,"Is Inactive"
        ,"Cost"
        ,"Cost Category Internal ID"
        ,"Cost Category Name"
        ,NULL AS "Last Purchase Price"
        ,"Consumption Unit Internal ID"
        ,"Consumption Unit Name"
        ,NULL AS "Sale Unit Internal ID"
        ,NULL AS "Sale Unit Name"
        ,"Units Type Internal ID"
        ,"Units Type Name"
        ,NULL AS "Producer"
        ,"Tax Schedule Internal ID"
        ,"Tax Schedule Name"
    FROM {{ ref('stg_ns_other_charge_purchase_item') }}

    UNION ALL

    SELECT
        'SERVICE_PURCHASE_ITEM' as "Source Table"
        ,"Service Purchase Item Internal ID" AS "Internal ID"
        ,NULL AS "Asset Account Internal ID"
        ,NULL AS "Asset Account Name"
        ,"Display Name"
        ,'For Purchase' AS "Item Subtype"
        ,'Service' AS "Item Type"
        ,"Item ID"
        ,"Class Internal ID"
        ,"Class Name"
        ,"Is Inactive"
        ,"Cost"
        ,"Cost Category Internal ID"
        ,"Cost Category Name"
        ,NULL AS "Last Purchase Price"
        ,"Consumption Unit Internal ID"
        ,"Consumption Unit Name"
        ,NULL AS "Sale Unit Internal ID"
        ,NULL AS "Sale Unit Name"
        ,"Units Type Internal ID"
        ,"Units Type Name"
        ,NULL AS "Producer"
        ,"Tax Schedule Internal ID"
        ,"Tax Schedule Name"
    FROM {{ ref('stg_ns_service_purchase_item') }}

    UNION ALL

    SELECT
        'SERVICE_SALE_ITEM' as "Source Table"
        ,"Service Sale Item Internal ID" AS "Internal ID"
        ,NULL AS "Asset Account Internal ID"
        ,NULL AS "Asset Account Name"
        ,"Display Name"
        ,'For Sale' AS "Item Subtype"
        ,'Service' AS "Item Type"
        ,"Item ID"
        ,"Class Internal ID"
        ,"Class Name"
        ,"Is Inactive"
        ,NULL AS "Cost"
        ,"Cost Category Internal ID"
        ,"Cost Category Name"
        ,NULL AS "Last Purchase Price"
        ,"Consumption Unit Internal ID"
        ,"Consumption Unit Name"
        ,"Sale Unit Internal ID"
        ,"Sale Unit Name"
        ,"Units Type Internal ID"
        ,"Units Type Name"
        ,NULL AS "Producer"
        ,"Tax Schedule Internal ID"
        ,"Tax Schedule Name"
    FROM {{ ref('stg_ns_service_sale_item') }}


    /*
    UNION ALL

    SELECT 
        "InternalId",
        '' as "Asset Acct",
        "Item ID",
        '' as "Item Name",
        '' as "Class",
        '' as "Brand",
        '' as "Sub-Brand",
        '' as "Item Classification",
        '' as "Item Status",
        "IsInactive",
        0 as "Cost",
        '' as "Cost Category (Reporting)",
        '' as "Cost Category",
        0 as "Last Purchase Price",
        '' as "Consumption Unit",
        '' as "Sale Unit",
        '' as "Units Type",
        '' as "Item Category 1",
        FALSE as "Producer",
        '' as "Tax Schedule",
        'SALESTAXITEM' as "Source Table"
    --FROM ARCHIVE.SALESTAXITEM
    --FROM RAW."cd_ns_salestaxitem"
    FROM ref('ns_salestaxitem')
    */
)

SELECT *
FROM consolidated_items
