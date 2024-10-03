{{config(schema='STAGING',enabled=false)}}

WITH source AS (
    SELECT
        PROFIT_CENTER AS "Profit Center"
        ,PROFIT_CENTER_SHORT AS "Profit Center Short"
        ,PROFIT_CENTER_LONG AS "Profit Center Long"
        ,PC_DEPARTMENT AS "Profit Center Department"
        ,PERSON_RESP AS "Person Responsible"
        ,USR_RESP AS "User Responsible"
        ,PC_GROUP AS "Profit Center Group"
        ,L1 AS "Level 1"
        ,LEVELKEY1 AS "Level Key 1"
        ,PROFIT_CENTER_L2 AS "Profit Center Level 2"
        ,PROFIT_CENTER_LEVELKEY2 AS "Profit Center Level Key 2"
        ,PROFIT_CENTER_L3 AS "Profit Center Level 3"
        ,PROFIT_CENTER_LEVELKEY3 AS "Profit Center Level Key 3"
        ,PROFIT_CENTER_L4 AS "Profit Center Level 4"
        ,PROFIT_CENTER_LEVELKEY4 AS "Profit Center Level Key 4"
        ,PROFIT_CENTER_L5 AS "Profit Center Level 5"
        ,PROFIT_CENTER_LEVELKEY5 AS "Profit Center Level Key 5"
        ,PROFIT_CENTER_L6 AS "Profit Center Level 6"
        ,PROFIT_CENTER_LEVELKEY6 AS "Profit Center Level Key 6"
        ,PROD_CAT AS "Product Category"
    FROM BOSE_DATALAKE_SHARE.BOSE_PROFESSIONAL_DATASHARE.BPRO_DIM_PROFIT_CENTER
)

SELECT *
FROM source