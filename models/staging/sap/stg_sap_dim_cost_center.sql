{{config(schema='STAGING',enabled=false)}}

WITH source AS (
    SELECT
        COST_CENTER AS "Cost Center"
        ,CC_DESC AS "CC Description"
        ,USER_RESP AS "User Resp"
        ,DEPARTMENT AS "Department"
        ,COST_CENTER_CAT AS "Cost Center Category"
        ,STANDARD_HIERARCHY AS "Standard Hierarchy"
        ,COMPANY_CODE AS "Company Code"
        ,BUSINESS_AREA AS "Business Area"
        ,FUNCTIONAL_AREA AS "Functional Area"
        ,PROFIT_CENTER AS "Profit Center"
        ,TELE1 AS "Tele 1"
        ,DIRECT_INDIRECT_STATUS AS "Direct Indirect Status"
        ,CREATED_BY AS "Created By"
        ,SAP_CREATED_DATE AS "SAP Created Date"
        ,LAST_FLG AS "Last Flag"
        ,PERSON_RESPONSIBLE AS "Person Responsible"
        ,VALID_FROM_DATE AS "Valid From Date"
        ,VALID_TO_DATE AS "Valid To Date"
        ,CLOSED_FLG AS "Closed Flag"
        ,CC_NAME AS "CC Name"
        ,LCK_ACT_PRIMARY_COSTS AS "Lock Account Primary Costs"
        ,LCK_ACT_SECOND_COSTS AS "Lock Account Secondary Costs"
        ,ADDR_TITLE AS "Address Title"
        ,ADDR_NAME1 AS "Address Name 1"
        ,ADDR_NAME2 AS "Address Name 2"
        ,ADDR_NAME3 AS "Address Name 3"
        ,ADDR_NAME4 AS "Address Name 4"
        ,ADDR_STREET AS "Address Street"
        ,ADDR_POBOX AS "Address PO Box"
        ,ADDR_CITY_LOCATION AS "Address City Location"
        ,ADDR_POSTAL_CODE AS "Address Postal Code"
        ,ADDR_DISTRICT AS "Address District"
        ,ADDR_POBOX_POSTALCD AS "Address PO Box Postal Code"
        ,ADDR_COUNTRY AS "Address Country"
        ,ADDR_REGION_STATE AS "Address Region State"
        ,ADDR_TAX_JURISDICTION AS "Address Tax Jurisdiction"
        ,DIRECT_INDIRECT_TELE2 AS "Direct Indirect Tele 2"
        ,LOCKED_FLG AS "Locked Flag"
        ,ACTIVE_FLG AS "Active Flag"
    FROM BOSE_DATALAKE_SHARE.BOSE_PROFESSIONAL_DATASHARE.BPRO_DIM_COST_CENTER
)

SELECT *
FROM source