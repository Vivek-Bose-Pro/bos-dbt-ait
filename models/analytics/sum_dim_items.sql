{{config(enabled=true)}}

WITH source AS (
SELECT
*
FROM {{ ref('ns_ad_rpt_items') }}


UNION 

SELECT
    m."ID"
    ,m."Item"
    ,m."Description"
    ,m."Description"
    ,m."ID" || ' - ' || m."Description" AS "Item With Description"
    ,null AS "Class ID"
    ,m."Company"
    ,m."Product Market"
    ,m."Product Business"
    ,m."Product Category"
    ,m."Product Line"
    ,m."Model Group"
    ,m."Description" || '||' || m."Product Customer Market (SAP)"|| '>' ||m."Product Business (SAP)"|| '>' ||m."Product Category (SAP)"|| '>' ||m."Product Line (SAP)" AS "Class Alias"
    ,m."Country Of Manufacture"
    ,m."Country Of Origin ID"
    ,m."EAN/UPC"
    ,null as "Planning Category ID"
    ,CASE m."Available For Planning"
            WHEN 'FALSE' THEN 'No' 
            WHEN 'TRUE' THEN 'Yes' 
            ELSE 'Not set'
        END AS "Available for Planning"
    ,CASE m."Available For Procurement"
            WHEN 'FALSE' THEN 'No'
            WHEN 'TTRUE' THEN 'Yes'
        ELSE 'Not set'
        END AS "Available for Procurement"
    ,CASE m."Available For Sale"
            WHEN 'FALSE' THEN 'No'
            WHEN 'TRUE' THEN 'Yes'
        ELSE 'Not set'
        END AS "Available for Sale"
    ,null AS "Created On Date"
    ,null AS "End of Life Date"
    ,null AS "Scrap Date"
    ,null AS "Webstore Product type ID"
    ,TO_CHAR(m."Length") AS "Length"
    ,TO_CHAR(m."Width") AS "Width"
    ,TO_CHAR(m."Height") AS "Height"
    ,m."Dimension Unit ID"
    ,CASE
    WHEN m."Dimension Unit ID" = 3 THEN 'mm'
        ELSE NULL 
        END AS "Dimension Unit"
    ,m."Length"*m."Width"*m."Height" AS "Volume"
    ,null AS "Voume Unit"
    ,m."Weight"
    ,m."Weight Unit ID"
    ,CASE 
        WHEN m."Weight Unit ID" = 3 THEN 'kg'
        WHEN m."Weight Unit ID" = 1 THEN 'lbs'
        ELSE NULL 
    END AS "Weight Unit"
    ,CASE 
        WHEN m."Display On Website" = 'TRUE' THEN 'Yes'
        ELSE 'No'
    END AS "Display on Website"
    ,null AS "Webstore Display Name"
    ,h."Material Type Description" AS "Type"
    ,h."Material Type Description" AS "Subtype"
    ,'No' AS "Fulfillable"
    ,null AS "Pricing Group ID"
    ,'40100 Revenue : Gross Revenue' AS "Income Account"
    ,m."Company"|| ' :' ||m."Product Market"|| ' :' ||m."Product Business"|| ' :' ||m."Product Category"|| ' :' ||m."Product Line" AS "Fully Qualified Class Name"
    ,null AS "External ID"
    ,m."Status"
    ,null AS "CRM ID"
FROM {{ ref('sap_csv_materials_to_load') }} m
    LEFT JOIN {{ ref('sap_dim_material_mstr_with_pc_hierarchy') }} h ON m."Item" = h."Product Code Clean"

UNION

SELECT
    s."ID" || ' - ' || s."Type"
    ,S."Item"
    ,S."Description"
    ,s."Description"
    ,s."ID" || ' - ' || s."Description" AS "Item With Description"
    ,null AS "Class ID"
    ,s."Company"
    ,s."Product Market"
    ,s."Product Business"
    ,s."Product Category"
    ,s."Product Line"
    ,s."Model Group"
    ,s."Description" || '||' || s."Product Market"|| '>' ||s."Product Business"|| '>' ||s."Product Category"|| '>' ||s."Product Line" AS "Class Alias"
    ,null AS "Country of Manufacture"
    ,null AS "Country of Origin ID"
    ,null AS "EAN/UPC"
    ,null as "Planning Category ID"
    ,'Not set' AS "Available For Planning"
    ,'Not set' AS "Available for Procurement"
    ,'Not set' AS "Available for Sale"
    ,null AS "Created On Date"
    ,null AS "End of Life Date"
    ,null AS "Scrap Date"
    ,null AS "Webstore Product type ID"
    ,null AS "Length"
    ,null AS "Width"
    ,null AS "Height"
    ,null AS "Dimension Unit ID"
    ,null AS "Dimension Unit"
    ,null AS "Volume"
    ,null AS "Voume Unit"
    ,null AS "Weight"
    ,null AS "Weight Unit ID"
    ,null AS "Weight Unit"
    ,CASE 
        WHEN s."Display On Website" = 'TRUE' THEN 'Yes'
        ELSE 'No'
    END AS "Display on Website"
    ,null AS "Webstore Display Name"
    ,s."Type" AS "Type"
    ,s."Type" AS "Subtype"
    ,'No' AS "Fulfillable"
    ,null AS "Pricing Group ID"
    ,s."Income Account"
    ,s."Company"|| ' :' ||s."Product Market"|| ' :' ||s."Product Business"|| ' :' ||s."Product Category"|| ' :' ||s."Product Line" AS "Fully Qualified Class Name"
    ,null AS "External ID"
    ,s."Status"
    ,null AS "CRM ID"
FROM {{ ref('sap_csv_shipping_conditions') }} s



)

SELECT *
FROM source


