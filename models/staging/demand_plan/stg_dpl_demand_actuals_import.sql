{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "FORECAST_NAME" AS "Forecast Name"
        ,"Fiscal Year and Period (Number)" AS "Fiscal Year And Period (Number)"
        ,"MATERIAL" AS "Material"
        ,"ACTUAL_UNITS" AS "Actual Units"
        ,"SALES_ORGANIZATION" AS "Sales Organization"
        ,"SALES_OFFICE" AS "Sales Office"
        ,"SALES_GROUP" AS "Sales Group"
        ,"PLANT" AS "Plant"
    FROM BOS_DB.RAW.DEMAND_ACTUALS_IMPORT
)

SELECT *
FROM source