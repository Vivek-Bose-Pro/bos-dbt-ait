{{config(enabled=false)}}

WITH Consolidated_Items AS (

SELECT 
    "InternalId",
    "Asset Acct",
    "Item ID",
    "Item Name",
    "Class",
    "Brand",
    "Sub-Brand",
    "Item Classification",
    "Item Status",
    "IsInactive",
    "Cost",
    "Cost Category (Reporting)",
    "Cost Category",
    "LastPurchasePrice" as "Last Purchase Price",
    "Consumption Unit",
    "Sale Unit",
    "Units Type",
    "Item Category 1",
    "Producer",
    "Tax Schedule",
    'ASSEMBLYITEM' as "Source Table"
--FROM ARCHIVE.ASSEMBLYITEM
--FROM RAW."cd_ns_assemblyitem"
FROM {{ref('ns_assemblyitem')}}

UNION ALL

SELECT 
    "InternalId",
    "Asset Acct",
    "Item ID",
    "Item Name",
    "Class",
    "Brand",
    "Sub-Brand",
    "Item Classification",
    "Item Status",
    "IsInactive",
    "Cost",
    "Cost Category (Reporting)",
    "Cost Category",
    "LastPurchasePrice" as "Last Purchase Price",
    "Consumption Unit",
    "Sale Unit",
    "Units Type",
    "Item Category 1",
    "Producer",
    "Tax Schedule",
    'INVENTORYITEM' as "Source Table"
--FROM ARCHIVE.INVENTORYITEM
--FROM RAW."cd_ns_inventoryitem"
FROM {{ref('ns_inventoryitem')}}

UNION ALL

SELECT 
    "InternalId",
    '' as "Asset Acct",
    "Item ID",
    "Item Name",
    "Class",
    "Brand",
    "Sub-Brand",
    "Item Classification",
    "Item Status",
    "IsInactive",
    0 as "Cost",
    '' as "Cost Category (Reporting)",
    '' as "Cost Category",
    0 as "Last Purchase Price",
    "Consumption Unit",
    "Sale Unit",
    "Units Type",
    '' as "Item Category 1",
    "Producer",
    "Tax Schedule",
    'NONINVENTORYSALEITEM' as "Source Table"
--FROM ARCHIVE.NONINVENTORYSALEITEM
--FROM RAW."cd_ns_noninventorysaleitem"
FROM {{ref('ns_noninventorysaleitem')}}

  
UNION ALL

SELECT 
    "InternalId",
    '' as "Asset Acct",
    "Item ID",
    '' as "Item Name",
    "Class",
    "Brand",
    "Sub-Brand",
    "Item Classification",
    "Item Status",
    "IsInactive",
    "Cost",
    "Cost Category (Reporting)",
    "Cost Category",
    0 as "Last Purchase Price",
    '' as "Consumption Unit",
    '' as "Sale Unit",
    '' as "Units Type",
    "Item Category 1",
    FALSE as "Producer",
    "Tax Schedule",
    'NONINVENTORYPURCHASEITEM' as "Source Table"
--FROM ARCHIVE.NONINVENTORYPURCHASEITEM
--FROM RAW."cd_ns_noninventorypurchaseitem"
FROM {{ref('ns_noninventorypurchaseitem')}}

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
FROM {{ref('ns_salestaxitem')}}

)

SELECT *
FROM Consolidated_Items
