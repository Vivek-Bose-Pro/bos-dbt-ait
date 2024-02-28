{{config(enabled=true)}}

WITH consolidated_items AS (

    SELECT
        'ASSEMBLY_ITEM' AS "Source Table"
        ,"Assembly Item Internal ID" AS "Internal ID"
        ,"Asset Account Internal ID"
        ,"Asset Account Name"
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
        'INVENTORY_ITEM' as "Source Table"
        ,"Inventory Item Internal ID" AS "Internal ID"
        ,"Asset Account Internal ID"
        ,"Asset Account Name"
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
