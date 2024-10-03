{{config(schema='STAGING',enabled=false)}}

WITH source AS (
    SELECT
        COMPANY_CODE AS "Company Code"
        ,COMPANY_CODE_DESC AS "Company Code Description"
        ,CITY AS "City"
        ,CTRY AS "Country"
        ,L1 AS "L1"
        ,L2 AS "L2"
        ,L3 AS "L3"
        ,L4 AS "L4"
        ,CURRENCY_KEY AS "Currency Key"
        ,REGION AS "Region"
    FROM BOSE_DATALAKE_SHARE.BOSE_PROFESSIONAL_DATASHARE.BPRO_DIM_COMPANY_CODE
)

SELECT *
FROM source