{{config(schema='STAGING',enabled=false)}}

WITH source AS (
    SELECT
        IO_ORDER_NUM AS "IO Order Number"
        ,ORDER_DESC AS "Order Description"
        ,BUS_AREA AS "Business Area"
        ,COMP_CODE AS "Company Code"
        ,ORDER_TYPE AS "Order Type"
        ,CO_AREA AS "CO Area"
        ,CURRENCY_TYPE AS "Currency Type"
        ,ORDER_CATEGORY AS "Order Category"
        ,PLANT AS "Plant"
        ,PROFIT_CENTER AS "Profit Center"
        ,REQU_CCTR AS "Requesting Cost Center"
        ,RESP_CCTR AS "Responsible Cost Center"
        ,STATUS_SYS AS "Status System"
        ,BW_SYS_STATUS AS "BW System Status"
        ,WBS_ELEMENT AS "WBS Element"
        ,EXTERNAL_OBJECT AS "External Object"
        ,CATEGORY AS "Category"
        ,POST_CC AS "Post CC"
        ,RD_TAX_CREDIT AS "RD Tax Credit"
        ,RESPONSIBLE_PERSON AS "Responsible Person"
        ,COST_CENTER AS "Cost Center"
        ,USER1 AS "User 1"
        ,FUNC_AREA AS "Functional Area"
    FROM BOSE_DATALAKE_SHARE.BOSE_PROFESSIONAL_DATASHARE.BPRO_DIM_INTERNAL_ORDERS
)

SELECT *
FROM source