/* ------------------------------------------------
---
--- Name: Hunter Reilly
--- Date: 2024-12-11
--- Description: This model takes the raw NSPB
--- quantity forecast data and converts it into a 
--- usable and digestable format.
---
------------------------------------------------ */


{{config(schema='STAGING',enabled=true)}}


-- Prep RAW data for unpivoting, clean up column names, do basic transformations and filtering
WITH source AS (
    SELECT
        "CLASS" AS "Class"
        ,SUBSTRING("CLASS", 7) AS "Class ID"
        ,"SUBSIDIARY" AS "Subsidiary"
        ,SUBSTRING("SUBSIDIARY", 5) AS "Subsidiary ID"
        ,"LOCATION" AS "Location"
        ,SUBSTRING("LOCATION", 5) AS "Location ID"
        ,"DEPARTMENT" AS "Department"
        ,"TRACKER" AS "Tracker"
        ,"ITEM" AS "Item"
        ,SUBSTRING("ITEM", 3) AS "Item ID"
        ,"RELATIONSHIP" AS "Relationship"
        ,SUBSTRING("RELATIONSHIP", 4) AS "Relationship ID"
        ,"VERSION" AS "Version"
        ,"SCENARIO" AS "Scenario"
        ,"CURRENCY" AS "Currency"
        ,"YEARS" AS "Fiscal Year"
        ,"ACCOUNT" AS "Account"
        ,"TP1" AS "TP1"
        ,"TP2" AS "TP2"
        ,"TP3" AS "TP3"
        ,"TP4" AS "TP4"
        ,"TP5" AS "TP5"
        ,"TP6" AS "TP6"
        ,"TP7" AS "TP7"
        ,"TP8" AS "TP8"
        ,"TP9" AS "TP9"
        ,"TP10" AS "TP10"
        ,"TP11" AS "TP11"
        ,"TP12" AS "TP12"

        -- We want to ignore rows in the raw data that sum up to 0
        --,(
        --      COALESCE("TP1", 0)
        --    + COALESCE("TP2", 0)
        --    + COALESCE("TP3", 0)
        --    + COALESCE("TP4", 0)
        --    + COALESCE("TP5", 0)
        --    + COALESCE("TP6", 0)
        --    + COALESCE("TP7", 0)
        --    + COALESCE("TP8", 0)
        --    + COALESCE("TP9", 0)
        --    + COALESCE("TP10", 0)
        --    + COALESCE("TP11", 0)
        --    + COALESCE("TP12", 0)
        --) AS "Time Period Sum"

        ,"FILENAME" AS "File Name"
        ,"UPDATEDAT" AS "Updated At"
    FROM BOS_DB.RAW.BOS_NSPB_FORECAST

    -- Because the BOS_NSPB_FORECAST table contains both the quantity and ASP data, we need to 
    -- filter down to only the quantity data (does not equal 'SalesPriceInput'). We also want to 
    -- ignore files with 'Consolidated' anywhere in the name. And lastly, if the "Time Period Sum" 
    -- equals zero, we ignore the row
    WHERE "Account" <> 'SalesPriceInput' AND /*"Time Period Sum" <> 0 AND*/ "File Name" NOT LIKE '%Consolidated%'
)

-- Unpivot the data
,table_unpivot AS (
    SELECT 
        "Class"
        ,"Class ID"
        ,"Subsidiary"
        ,"Subsidiary ID"
        ,"Location"
        ,"Location ID"
        ,"Department"
        ,"Tracker"
        ,"Item"
        ,"Item ID"
        ,"Relationship"
        ,"Relationship ID"
        ,"Version"
        ,"Scenario"
        ,"Currency"
        ,"Fiscal Year"
        ,"Account"
        ,"File Name"
        ,"Updated At"
        ,"Month"
        ,"Monthly Quantity"
    FROM 
        source
    UNPIVOT (
        "Monthly Quantity" FOR "Month" IN ("TP1", "TP2", "TP3", "TP4", "TP5", "TP6", "TP7", "TP8", "TP9", "TP10", "TP11", "TP12")
    )
)

-- Join the fiscal calendar and add relevant columns
,fiscal_calendar_join AS (
    SELECT 
        tbl1.*
        ,tbl2."Fiscal Month"
        ,tbl2."Days In Fiscal Month"
        ,tbl2."Date"
        ,tbl2."First Date In Calendar Week"
        ,tbl2."Fiscal Year (Number)"
        ,tbl2."First Date In Fiscal Month"
        ,tbl2."Fiscal Year And Period (Number)"
    FROM (
        SELECT
            *
            ,SUBSTRING("Month", 3) AS "Fiscal Month (Number)"
        FROM table_unpivot
    ) tbl1
    LEFT JOIN {{ref('fiscal_calendar')}} tbl2 ON tbl1."Fiscal Year" = tbl2."Fiscal Year" AND tbl1."Fiscal Month (Number)" = tbl2."Fiscal Month (Number)"
)

-- Derive Bose current fiscal year from CURRENT_DATE
,current_fiscal_year AS (
    SELECT 
        CASE 
            WHEN MONTH(CURRENT_DATE) >= 4 THEN YEAR(CURRENT_DATE) + 1
            ELSE YEAR(CURRENT_DATE)
        END AS "Current Fiscal Year"
)

-- Calculate daily quantity, and null the denominator if 0
,daily_quantity_calculation AS (
    SELECT 
        *
        ,"Monthly Quantity" / NULLIF("Days In Fiscal Month", 0) AS "Daily Quantity"
    FROM fiscal_calendar_join
)

-- Join dimensional items table for item meta data
,class_join AS (
    SELECT
        tbl1.*
        --,tbl2."Product Market" AS "Class Name"
        ,tbl2."ID" AS "Item Internal ID"
        ,tbl2."Dimension Unit ID"
        ,tbl2."Weight Unit ID"
    FROM daily_quantity_calculation tbl1
    LEFT JOIN {{ref('sum_dim_items')}} tbl2 ON tbl1."Item ID" = tbl2."Item"
)

-- Generate the plan name from the date contained in the file name + the fiscal calendar
,plan_name_generation AS (
    SELECT 
        tbl1.*
        ,tbl2."Fiscal Year And Month" AS "Plan Name"
    FROM (
        SELECT
            *
            ,CASE 
                WHEN "File Name" IS NOT NULL THEN TO_DATE(TO_CHAR(TO_DATE(RIGHT(SUBSTRING("File Name", 1, LENGTH("File Name") - 4), 8),'YYYYMMDD'),'YYYY-MM-DD'))
            END AS "Quantity File Name Date"
        FROM class_join
    ) tbl1
    LEFT JOIN {{ref('fiscal_calendar')}} tbl2 ON tbl1."Quantity File Name Date" = tbl2."Date"
)

-- Create file order by executing DENSE_RANK() over the file name date, in order to get the freshest data
,file_order_column_generation AS (
    SELECT
        *
        ,(DENSE_RANK() OVER (ORDER BY "Quantity File Name Date" DESC)) AS "File Order"
    FROM plan_name_generation
)

-- Basic column ordering and final transformations
,column_ordering AS (
    SELECT
        --"Class"
        --,"Class ID"
        --"Class Name"
        "Subsidiary"
        ,"Subsidiary ID"
        ,"Location"
        ,"Location ID"
        ,"Department"
        ,"Tracker"
        ,"Item"
        ,"Item ID" AS "Item External ID"
        ,"Item Internal ID"
        ,"Dimension Unit ID"
        ,"Weight Unit ID"
        ,"Relationship"
        ,"Relationship ID"
        ,"Version"
        ,"Scenario"
        ,"Currency"
        ,"Fiscal Year"
        ,"Fiscal Month"
        ,"Fiscal Month (Number)"
        ,"Fiscal Year And Period (Number)"
        ,"Days In Fiscal Month"
        ,"Date"
        ,"Plan Name"
        ,"First Date In Calendar Week"
        ,"First Date In Fiscal Month"
        ,SUM("Monthly Quantity") AS "Monthly Quantity"
        ,SUM("Daily Quantity") AS "Daily Quantity"
        ,"Account"
        ,"File Name" AS "Quantity File Name"
        ,"Quantity File Name Date"
        ,"Updated At"
        ,"File Order"
    FROM file_order_column_generation
    GROUP BY
        "Subsidiary"
        ,"Subsidiary ID"
        ,"Location"
        ,"Location ID"
        ,"Department"
        ,"Tracker"
        ,"Item"
        ,"Item External ID"
        ,"Item Internal ID"
        ,"Dimension Unit ID"
        ,"Weight Unit ID"
        ,"Relationship"
        ,"Relationship ID"
        ,"Version"
        ,"Scenario"
        ,"Currency"
        ,"Fiscal Year"
        ,"Fiscal Month"
        ,"Fiscal Month (Number)"
        ,"Fiscal Year And Period (Number)"
        ,"Days In Fiscal Month"
        ,"Date"
        ,"Plan Name"
        ,"First Date In Calendar Week"
        ,"First Date In Fiscal Month"
        ,"Account"
        ,"Quantity File Name"
        ,"Quantity File Name Date"
        ,"Updated At"
        ,"File Order"
)

-- Final result set
SELECT *
FROM column_ordering