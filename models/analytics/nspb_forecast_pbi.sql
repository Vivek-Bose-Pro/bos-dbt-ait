{{config(enabled=true)}}

WITH source AS (
    SELECT
        "Class"
        ,"Class ID"
        ,"Class Name"
        ,"Subsidiary"
        ,"Subsidiary ID" AS "Old Subsidiary ID"
        ,CASE
            WHEN "Class Name" = 'Installed' AND "Subsidiary ID" = '13' AND "Location ID" = '19' AND "Relationship ID" = '364' THEN '4'
            ELSE "Subsidiary ID"
        END AS "NetSuite Subsidiary Internal ID"
        ,"Location"
        ,"Location ID" AS "Old Location ID"
        ,CASE
            WHEN "Class Name" = 'Installed' AND "Subsidiary ID" = '13' AND "Location ID" = '19' AND "Relationship ID" = '364' THEN '16'
            ELSE "Location ID"
        END AS "NetSuite Location Internal ID"
        ,"Department"
        ,"Tracker"
        ,"Item"
        ,"Item Internal ID" AS "Item ID"
        ,"Item External ID"
        ,1 AS "NetSuite Unit of Measure Internal ID"
        ,"First Date In Calendar Week" AS "Week Start Date"
        ,CASE 
            WHEN DAYNAME(TO_DATE("Date")) = 'Mon' THEN 'Monday'
            WHEN DAYNAME(TO_DATE("Date")) = 'Tue' THEN 'Tuesday'
            WHEN DAYNAME(TO_DATE("Date")) = 'Wed' THEN 'Wednesday'
            WHEN DAYNAME(TO_DATE("Date")) = 'Thu' THEN 'Thursday'
            WHEN DAYNAME(TO_DATE("Date")) = 'Fri' THEN 'Friday'
            WHEN DAYNAME(TO_DATE("Date")) = 'Sat' THEN 'Saturday'
            WHEN DAYNAME(TO_DATE("Date")) = 'Sun' THEN 'Sunday'
        END AS "Day Of The Week"
        ,"Relationship"
        ,"Relationship ID" AS "Planning Region ID"
        ,"Version"
        ,"Scenario"
        ,"Fiscal Year"
        ,"Fiscal Month"
        ,"Fiscal Month (Number)"
        ,"Fiscal Year And Period (Number)" AS "Fiscal Year and Period"
        ,"First Date In Fiscal Month" AS "First Date in Fiscal Month"
        ,"Days In Fiscal Month"
        ,"Date"
        ,"Monthly Quantity" AS "Forecasted Units"
        ,"Daily Quantity"
        ,"Quantity File Name"
        ,"Quantity File Name Date"
        ,"First Date In Calendar Week"
        ,"Account"
        ,"Updated At"
    FROM {{ref('stg_nspb_forecast_quantity')}}
)

,quantity_ranked_data AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            PARTITION BY DATE_TRUNC('MONTH', TO_DATE("Quantity File Name Date"))
            ORDER BY TO_DATE("Quantity File Name Date") ASC
        ) AS "Rank Within Month"
    FROM source
)

,quantity_filtered_data AS (
    SELECT
        *
    FROM quantity_ranked_data
    WHERE "Rank Within Month" = 1
)

,asp_ranked_data AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            PARTITION BY DATE_TRUNC('MONTH', TO_DATE("ASP File Name Date"))
            ORDER BY TO_DATE("ASP File Name Date") ASC
        ) AS "Rank Within Month"
    FROM {{ref('stg_nspb_forecast_asp')}}
)

,asp_filtered_data AS (
    SELECT
        *
    FROM asp_ranked_data
    WHERE "Rank Within Month" = 1
)

,asp_join AS (
    SELECT 
        tbl1.*
        ,tbl2."Monthly Price"
        ,tbl2."Monthly Price USD" AS "Forecasted Revenue USD"
        ,tbl2."Daily Price"
        ,tbl2."Daily Price USD"
        ,tbl2."Currency"
        ,tbl2."Rate"
        ,tbl2."ASP File Name"
        ,tbl2."ASP File Name Date"
    FROM quantity_filtered_data tbl1
    LEFT JOIN asp_filtered_data tbl2 
        ON tbl1."Date" = tbl2."Date"
        AND tbl1."Item" = tbl2."Item"
        AND tbl1."Subsidiary" = tbl2."Subsidiary"
        AND tbl1."Location" = tbl2."Location"
        AND tbl1."Relationship" = tbl2."Relationship"
        AND DATE_TRUNC(MONTH, tbl1."Quantity File Name Date") = DATE_TRUNC(MONTH, tbl2."ASP File Name Date")
)

,plan_name_generation AS (
    SELECT 
        tbl1.*
        ,tbl2."Fiscal Year And Month" AS "Plan Name"
    FROM asp_join AS tbl1
    LEFT JOIN {{ref('fiscal_calendar')}} tbl2 ON tbl1."Quantity File Name Date" = tbl2."Date"
)

,lag_column_generation AS (
    SELECT
        *
        ,(DENSE_RANK() OVER (ORDER BY "Quantity File Name Date" DESC)) - 1 AS "Lag"
    FROM plan_name_generation
)

,column_ordering AS (
    SELECT
        "Plan Name"
        ,"NetSuite Subsidiary Internal ID" AS "Subsidiary ID"
        ,"Planning Region ID"
        ,"NetSuite Location Internal ID" AS "Location ID"
        --,"Item External ID"
        --,"Class ID"
        --,"Fiscal Year"
        ,"Item ID"
        ,"First Date in Fiscal Month"
        ,"Fiscal Year and Period"
        ,"Forecasted Units"
        ,ROUND(("Forecasted Revenue USD" * "Forecasted Units"),2) AS "Forecasted Revenue USD"
        ,"Lag"
    FROM lag_column_generation
)

SELECT *
FROM column_ordering
WHERE "Forecasted Units" > 0 --AND "Item External ID" = '829380-0110' AND "Old Location ID" = 17
GROUP BY ALL