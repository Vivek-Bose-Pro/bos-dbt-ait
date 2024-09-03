{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "Fiscal Year and Period (Number)" AS "Fiscal Year And Period (Number)"
        ,"MATERIAL" AS "Material"
        ,"FORECASTED_UNITS" AS "Forecasted Units"
        ,"FORECASTED_REVENUE_USD" AS "Forecasted Revenue USD"
        ,"SALES_ORGANIZATION" AS "Sales Organization"
        ,"SALES_OFFICE" AS "Sales Office"
        ,"SALES_GROUP" AS "Sales Group"
        ,"PLANT" AS "Plant"
        ,"FORECAST_NAME" AS "Forecast Name"
    FROM BOS_DB.RAW.DEMAND_PLAN_IMPORT
)

SELECT *
FROM source