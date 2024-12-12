/* ------------------------------------------------
---
--- Name: Hunter Reilly
--- Date: 2024-12-11
--- Description: This model combines both the ASP
--- and Quantity NSPB Forecast data into a  
--- PBI-ready export.
---
------------------------------------------------ */


{{config(enabled=true)}}


-- Pull source data and complete additional transformation steps
WITH source AS (
    SELECT
        "Class"
        ,"Class ID"
        ,"Class Name"
        ,"Subsidiary"
        ,"Subsidiary ID" AS "Old Subsidiary ID"
        ,"Location"
        ,"Location ID" AS "Old Location ID"


        -- Specific remapping needs for this export
        ,CASE
            WHEN "Class Name" = 'Installed' AND "Subsidiary ID" = '13' AND "Location ID" = '19' AND "Relationship ID" = '364' THEN '4'
            ELSE "Subsidiary ID"
        END AS "NetSuite Subsidiary Internal ID"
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


        -- Fastest way I could figure out to convert from a date to a full day name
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

-- Quantity data is often updated more than once a month, but the only data we care
-- about is the first file uploaded each month. This CTE and the one below it takes
-- the quantity data and filters it to the first file in each month
,quantity_ranked_data AS (
    SELECT
        *
        -- This looks kind of gnarly, but it's partitioning the data into month-sized
        -- chunks based on the truncated "Quantity File Name Date" column. It then 
        -- applies a dense rank function over these new partitions, which are ordered by
        -- the non-truncated "Quantity File Name Date" column, in ascending order. This
        -- means that the values with the lowest ranking (1) will be the earliest data
        -- for a given month
        ,DENSE_RANK() OVER (
            PARTITION BY DATE_TRUNC('MONTH', TO_DATE("Quantity File Name Date"))
            ORDER BY TO_DATE("Quantity File Name Date") ASC
        ) AS "Rank Within Month"
    FROM source
)

-- Filter to the lowest ranked data
,quantity_filtered_data AS (
    SELECT *
    FROM quantity_ranked_data
    WHERE "Rank Within Month" = 1
)

-- Exact same logic as above, just applied to the ASP data
,asp_ranked_data AS (
    SELECT
        *
        ,DENSE_RANK() OVER (
            PARTITION BY DATE_TRUNC('MONTH', TO_DATE("ASP File Name Date"))
            ORDER BY TO_DATE("ASP File Name Date") ASC
        ) AS "Rank Within Month"
    FROM {{ref('stg_nspb_forecast_asp')}}
)

-- Filter to the lowest ranked data
,asp_filtered_data AS (
    SELECT *
    FROM asp_ranked_data
    WHERE "Rank Within Month" = 1
)

-- Where I join the Quantity and ASP data together. This is a messy join, no
-- matter how you do it, as there is no primary/foreign key relationship
-- between these files
,quantity_asp_join AS (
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

-- Generates a plan named, based on the given requirements, from the fiscal calendar model
,plan_name_generation AS (
    SELECT 
        tbl1.*
        ,tbl2."Fiscal Year And Month" AS "Plan Name"
    FROM quantity_asp_join AS tbl1
    LEFT JOIN {{ref('fiscal_calendar')}} tbl2 ON tbl1."Quantity File Name Date" = tbl2."Date"
)

-- Generates a column called "Lag" which indicates freshness of the data (indexed at 0).
-- Since this model contains historic data snapshots, "Lag" is a critical column
,lag_column_generation AS (
    SELECT
        *
        ,(DENSE_RANK() OVER (ORDER BY "Quantity File Name Date" DESC)) - 1 AS "Lag"
    FROM plan_name_generation
)

-- Eliminate column bloat, order column for the final output, and complete some additional
-- minor transformations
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

-- Final output where we actually have forecasted units, with a GROUP BY ALL, just to be safe :)
SELECT *
FROM column_ordering
WHERE "Forecasted Units" > 0
GROUP BY ALL