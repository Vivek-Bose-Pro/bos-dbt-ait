{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        ID AS "ID"
        ,ITEM AS "Item"
        ,DESCRIPTION AS "Description"
        ,COMPANY AS "Company"
        ,PRODUCT_MARKET AS "Product Market"
        ,PRODUCT_BUSINESS AS "Product Business"
        ,PRODUCT_CATEGORY AS "Product Category"
        ,PRODUCT_LINE AS "Product Line"
        ,MODEL_GROUP AS "Model Group"
        ,COUNTRY_OF_MANUFACTURE AS "Country Of Manufacture"
        ,COUNTRY_OF_ORIGIN_ID AS "Country Of Origin ID"
        ,"EAN/UPC" AS "EAN/UPC"
        ,AVAILABLE_FOR_PLANNING AS "Available For Planning"
        ,AVAILABLE_FOR_PROCUREMENT AS "Available For Procurement"
        ,AVAILABLE_FOR_SALE AS "Available For Sale"
        ,LENGTH AS "Length"
        ,WIDTH AS "Width"
        ,HEIGHT AS "Height"
        ,DIMENSION_UNIT_ID AS "Dimension Unit ID"
        ,WEIGHT AS "Weight"
        ,WEIGHT_UNIT_ID AS "Weight Unit ID"
        ,DISPLAY_ON_WEBSITE AS "Display On Website"
        ,STATUS AS "Status"
        ,"Product Division (SAP)" AS "Product Division (SAP)"
        ,"Product Business (SAP)" AS "Product Business (SAP)"
        ,"Product Customer Market (SAP)" AS "Product Customer Market (SAP)"
        ,"Product Category (SAP)" AS "Product Category (SAP)"
        ,"Product Line (SAP)" AS "Product Line (SAP)"
        ,"Product Family (SAP)" AS "Product Family (SAP)"
        ,"Profit Center (SAP)" AS "Profit Center (SAP)"
    FROM BOS_DB.SAP.SAP_MATERIALS_TO_LOAD_20240911_CSV
)

SELECT *
FROM source