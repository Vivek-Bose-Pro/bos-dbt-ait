{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        ID AS "ID"
        ,ITEM AS "Item"
        ,DESCRIPTION AS "Description"
        ,ADDITIONAL_DESCRIPTION AS "Additional Description"
        ,SUBSIDIARY AS "Subsidiary"
        ,DISPLAY_ON_WEBSITE AS "Display On Website"
        ,COMPANY AS "Company"
        ,PRODUCT_MARKET AS "Product Market"
        ,PRODUCT_BUSINESS AS "Product Business"
        ,PRODUCT_CATEGORY AS "Product Category"
        ,PRODUCT_LINE AS "Product Line"
        ,MODEL_GROUP AS "Model Group"
        ,STATUS AS "Status"
        ,TYPE AS "Type"
        ,INCOME_ACCOUNT AS "Income Account"
        ,"Shipping Condition (SAP)" AS "Shipping Condition (SAP)"
    FROM BOS_DB.SAP.SAP_SHIPPING_CONDITIONS_20240731_CSV
)

SELECT *
FROM source