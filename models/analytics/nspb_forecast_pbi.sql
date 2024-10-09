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
        ,1 AS "NetSuite Unit of Measure Internal ID"
        ,"First Date In Fiscal Week" AS "Week Start Date"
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
        ,"Days In Fiscal Month"
        ,"Date"
        ,"First Date In Fiscal Week"
        ,"First Date In Fiscal Month" AS "First Date in Fiscal Month"
        ,"Fiscal Year And Period (Number)" AS "Fiscal Year and Period"
        ,"Monthly Price"
        ,"Monthly Price USD" AS "Forecasted Revenue USD"
        ,"Daily Price"
        ,"Daily Price USD"
        ,"Currency"
        ,"Rate"
        ,"Account"
        ,"File Name" AS "ASP File Name"
        ,"Updated At"
    FROM {{ref('stg_nspb_forecast_asp')}}
)

,quantity_join AS (
    SELECT 
        tbl1.*
        ,tbl2."Monthly Quantity" AS "Forecasted Units"
        ,tbl2."Daily Quantity"
        ,tbl2."File Name" AS "Quantity File Name"
    FROM source tbl1
    LEFT JOIN {{ref('stg_nspb_forecast_quantity')}} tbl2 
        ON tbl1."Date" = tbl2."Date"
        AND tbl1."Class" = tbl2."Class"
        AND tbl1."Item" = tbl2."Item"
        AND tbl1."Subsidiary" = tbl2."Subsidiary"
        AND tbl1."Location" = tbl2."Location"
        AND tbl1."Relationship" = tbl2."Relationship"
)

,plan_name_generation AS (
    SELECT 
        tbl1.*
        ,tbl2."Fiscal Year And Month" AS "Plan Name"
    FROM (
        SELECT
            *
            ,CASE 
                WHEN "Quantity File Name" IS NULL THEN TO_CHAR(TO_DATE(RIGHT(SUBSTRING("ASP File Name", 1, LENGTH("ASP File Name") - 4), 8),'YYYYMMDD'),'YYYY-MM-DD')
                WHEN "Quantity File Name" IS NOT NULL THEN TO_CHAR(TO_DATE(RIGHT(SUBSTRING("Quantity File Name", 1, LENGTH("Quantity File Name") - 4), 8),'YYYYMMDD'),'YYYY-MM-DD') 
            END AS "File Name Date"
        FROM quantity_join
    ) tbl1
    LEFT JOIN {{ref('fiscal_calendar')}} tbl2 ON tbl1."File Name Date" = tbl2."Date"
)

,lag_column_generation AS (
    SELECT
        *
        ,(DENSE_RANK() OVER (ORDER BY "File Name Date" DESC)) - 1 AS "Lag"
    FROM plan_name_generation
)

,column_ordering AS (
    SELECT
        "Plan Name"
        ,"NetSuite Subsidiary Internal ID" AS "Subsidiary ID"
        ,"Planning Region ID"
        ,"NetSuite Location Internal ID" AS "Location ID"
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
WHERE "Forecasted Units" > 0
--WHERE "Subsidiary ID" = 4 AND "First Date in Fiscal Month" > CURRENT_DATE
GROUP BY ALL
ORDER BY "Subsidiary ID" ASC, "Location ID" ASC, "Item ID" ASC, "First Date in Fiscal Month" ASC, "Plan Name" ASC
--GROUP BY ALL
--ORDER BY "Planning Region ID" ASC, "Subsidiary" ASC, "Location" ASC, "Item" ASC, "Date" ASC
--ORDER BY "NetSuite Subsidiary Internal ID" DESC, "NetSuite Location Internal ID" DESC, "NetSuite Item Internal ID" DESC, "Week Start Date" DESC
--WHERE 
--    "Class Name" = 'Installed' 
--    AND "Subsidiary" = 'SUB_13' 
--    AND "Relationship ID" = 'TReg'