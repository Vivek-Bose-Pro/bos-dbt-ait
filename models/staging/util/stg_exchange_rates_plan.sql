{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        ID AS "ID"
        ,CURRENCY AS "Currency"
        ,RATE AS "Rate"
        ,FISCAL_YEAR AS "Fiscal Year"
    FROM BOS_DB.RAW.EXCHANGE_RATES_PLAN
)

SELECT *
FROM source