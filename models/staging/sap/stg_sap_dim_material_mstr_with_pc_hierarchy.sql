{{config(schema='STAGING',enabled=false)}}

WITH source AS (
    SELECT
        MATERIAL AS "Material"
        ,PROD_CODE_CLEAN AS "Product Code Clean"
        ,MATERIAL_DESCRIPTION AS "Material Description"
        ,MATL_TYPE AS "Material Type"
        ,MAT_TYPE_DESC AS "Material Type Description"
        ,PROFITCENTER_CODE AS "Profit Center Code"
        ,PROFITCENTER AS "Profit Center"
        ,DIVISION AS "Division"
        ,BUSINESS_UNIT AS "Business Unit"
        ,CUST_MARKET AS "Customer Market"
        ,PROD_CATEGORY AS "Product Category"
        ,PROD_LINE AS "Product Line"
        ,PRODUCT_FAMILY AS "Product Family"
        ,DIVISION_CODE AS "Division Code"
        ,BUSINESS_CODE AS "Business Code"
        ,CUST_MARKET_CODE AS "Customer Market Code"
        ,CATEGORY_CODE AS "Category Code"
        ,PROD_LINE_CODE AS "Product Line Code"
        ,PRODUCT_FAMILY_CODE AS "Product Family Code"
        ,QUALITY AS "Quality"
        ,PROFIT_CENTER_LONG AS "Profit Center Long"
    FROM BOSE_DATALAKE_SHARE.BOSE_PROFESSIONAL_DATASHARE.BPRO_DIM_MATERIAL_MSTR_WITH_PC_HIERARCHY
)

SELECT *
FROM source