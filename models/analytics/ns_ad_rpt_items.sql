{{config(enabled=true)}}

/*
 * This is connecting to the BOS_NET_SUITE_SUITE_ANALYTICS_CONNECT_9101344 schema because not all of the columns
 * are in ANALYTICS.
 * 
 * This table should be unioned with
 * - Shipping Items from NetSuite (saved search export? : Shipping Items (Snowflake), search id 2390)
 * - SAP items
 * - SAP Shipping Items
 *
 * One missing field from the table is the HTS code, and the NetSuite field name will be something like manufacturertariff
 */

WITH Item_Joins AS (

    SELECT
        Items."ID"
        ,Items."Item ID" AS "Item"
        ,Items."Display Name" AS "Description"
        ,Items."Description" AS "Additional Description"
        ,Items."Item ID" || ' - ' || Items."Display Name" AS "Item With Description"
        ,Items."Class" AS "Class ID"
        ,SPLIT_PART(Classes."Full Name", ' : ', 1) AS "Company"
        ,SPLIT_PART(Classes."Full Name", ' : ', 2) AS "Product Market"
        ,SPLIT_PART(Classes."Full Name", ' : ', 3) AS "Product Business"
        ,SPLIT_PART(Classes."Full Name", ' : ', 4) AS "Product Category"
        ,SPLIT_PART(Classes."Full Name", ' : ', 5) AS "Product Line"
        ,SPLIT_PART(Classes."Full Name", ' : ', 6) AS "Model Group"
        ,REGEXP_REPLACE(Classes."NSPB Alias",'&gt;','>') AS "Class Alias"
        ,Items."Country of Manufacture"
        ,Items."Country of Origin ID"
        ,Items."UPC Code" AS "EAN/UPC"
        ,Items."Planning Item Category" AS "Planning Category ID"
        ,CASE Items."Available for Planning" 
            WHEN 'F' THEN 'No' 
            WHEN 'T' THEN 'Yes' 
            ELSE 'Not set'
        END AS "Available for Planning"
        ,CASE Items."Available for Procurement"
            WHEN 'F' THEN 'No'
            WHEN 'T' THEN 'Yes'
            ELSE 'Not set'
        END AS "Available for Procurement"
        ,CASE Items."Available for Sale"
            WHEN 'F' THEN 'No'
            WHEN 'T' THEN 'Yes'
            ELSE 'Not set'
        END AS "Available for Sale"
        ,CAST(Items."Created On Date" AS Date) AS "Created On Date"
        ,CAST(Items."End of Life Date" AS Date) AS "End of Life Date"
<<<<<<< HEAD
=======
        ,CAST(Items."Scrap Date" AS Date) AS "Scrap Date"
>>>>>>> e928512e50bec7c92dc7cfbbfcca0652d0deba24
        ,Items."Webstore Product Type ID"
        ,Items."Item Package Length" AS "Length"
        ,Items."Item Package Width" AS "Width"
        ,Items."Item Package Height" AS "Height"
        ,Items."Dimension Unit ID"
<<<<<<< HEAD
        ,NULL AS "Volume"
        --,CAST(Items."Item Package Length"*Items."Item Package Width"*Items."Item Package Height" AS Number) AS "Volume"
        ,NULL AS "Volume Unit"
=======
        ,CASE
            WHEN Items."Dimension Unit ID" = 3 THEN 'mm'
            ELSE NULL
        END AS "Dimension Unit"
>>>>>>> e928512e50bec7c92dc7cfbbfcca0652d0deba24
        ,Items."Weight"
        ,Items."Weight Unit" AS "Weight Unit ID"
        ,CASE 
            WHEN Items."Weight Unit" = 3 THEN 'kg'
            WHEN Items."Weight Unit" = 1 THEN 'lbs'
            ELSE NULL 
        END AS "Weight Unit"
        ,CASE 
            WHEN Items."Is Online" = 'T' THEN 'Yes'
            ELSE 'No'
        END AS "Display on Website"
        ,Items."Store Display Name" AS "Webstore Display Name"
        ,Items."Item Type" AS "Type"
        ,Items."Subtype"
        ,CASE
            WHEN Items."Is Fulfillable" = 'T' THEN 'Yes'
            ELSE 'No'
        END AS "Fulfillable"
        ,Items."Pricing Group" AS "Pricing Group ID"
        ,IncomeAccounts."Display Name With Hierarchy" AS "Income Account"
        ,Classes."Full Name" AS "Fully Qualified Class Name"
        ,Items."External ID" AS "External ID"
        ,CASE 
            WHEN Items."Is Inactive" = 'T' THEN 'Inactive'
            ELSE 'Active'
        END AS "Status"
        ,OpportunityProducts."Product" AS "CRM ID"

    FROM {{ref('ns_ad_dim_item')}} AS Items
    --FROM BOS_DB.BOS_NET_SUITE_SUITE_ANALYTICS_CONNECT_9101344.ITEM AS Items
        
    LEFT JOIN {{ref('ns_ad_dim_classification')}} Classes ON Classes."ID" = Items."Class"
    LEFT JOIN {{ref('ns_ad_dim_account')}} AS IncomeAccounts ON IncomeAccounts."ID" = Items."Income Account" 
    LEFT JOIN {{ref('crm_products')}} AS OpportunityProducts ON OpportunityProducts."Product Code" = Items."Item ID"
    --LEFT JOIN {{ref('ns_dim_inventory_item')}} AS InventoryItem ON InventoryItem."Item ID" = Items."Item ID"

)

SELECT *
FROM Item_Joins