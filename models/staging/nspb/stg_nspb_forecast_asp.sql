/* ------------------------------------------------
---
--- Name: Hunter Reilly
--- Date: 2024-12-11
--- Description: This model takes the raw NSPB
--- ASP forecast data and converts it into a 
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
        ,CASE
            WHEN "RELATIONSHIP" = 'TReg' THEN "RELATIONSHIP"
            ELSE SUBSTRING("RELATIONSHIP", 4)
        END AS "Relationship ID"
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
        ,(
              COALESCE("TP1", 0)
            + COALESCE("TP2", 0)
            + COALESCE("TP3", 0)
            + COALESCE("TP4", 0)
            + COALESCE("TP5", 0)
            + COALESCE("TP6", 0)
            + COALESCE("TP7", 0)
            + COALESCE("TP8", 0)
            + COALESCE("TP9", 0)
            + COALESCE("TP10", 0)
            + COALESCE("TP11", 0)
            + COALESCE("TP12", 0)
        ) AS "Time Period Sum"

        ,"FILENAME" AS "File Name"
        ,"UPDATEDAT" AS "Updated At"
    FROM BOS_DB.RAW.BOS_NSPB_FORECAST

    -- Because the BOS_NSPB_FORECAST table contains both the quantity and ASP data, we need to 
    -- filter down to only the ASP data ('SalesPriceInput'). We also want to ignore files with 'Consolidated'
    -- anywhere in the name. And lastly, if the "Time Period Sum" equals zero, we ignore the row
    WHERE "Account" = 'SalesPriceInput' AND "Time Period Sum" <> 0 AND "File Name" NOT LIKE '%Consolidated%'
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
        ,"Monthly Price"
    FROM 
        source
    UNPIVOT (
        "Monthly Price" FOR "Month" IN ("TP1", "TP2", "TP3", "TP4", "TP5", "TP6", "TP7", "TP8", "TP9", "TP10", "TP11", "TP12")
    )
)

-- Join the fiscal calendar and add relevant columns
,fiscal_calendar_join AS (
    SELECT 
        tbl1.*
        ,tbl2."Fiscal Month"
        ,tbl2."Days In Fiscal Month"
        ,tbl2."Date"
        ,tbl2."First Date In Fiscal Week"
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

-- Calculate daily price, and null the denominator if 0
,daily_price_calculation AS (
    SELECT 
        *
        ,"Monthly Price" / NULLIF("Days In Fiscal Month", 0) AS "Daily Price"
    FROM fiscal_calendar_join
)

-- Join dimensional items table for item meta data
,class_join AS (
    SELECT
        tbl1.*
        ,tbl2."Product Market" AS "Class Name"
        ,tbl2."ID" AS "Item Internal ID"
        ,tbl2."Dimension Unit ID"
        ,tbl2."Weight Unit ID"
    FROM daily_price_calculation tbl1
    LEFT JOIN {{ref('sum_dim_items')}} tbl2 ON tbl1."Item ID" = tbl2."Item"
)

-- Join the current fiscal year in order to properly join the exchange rates table and relevant columns
,exchange_rate_join AS (
    SELECT 
        tbl1.*
        ,tbl2.*
        ,tbl3."Rate"
    FROM class_join tbl1
    LEFT JOIN current_fiscal_year tbl2
    LEFT JOIN {{ref('exchange_rates')}} tbl3 ON tbl2."Current Fiscal Year" = tbl3."Fiscal Year" AND tbl1."Currency" = tbl3."Currency"
)

-- Convert currency based on prices and exchange rates
,currency_conversion AS (
    SELECT 
        *
        ,"Monthly Price"*"Rate" AS "Monthly Price USD"
        ,"Daily Price"*"Rate" AS "Daily Price USD"
    FROM exchange_rate_join
)

-- Order columns and create "ASP File Name Date" column
,column_ordering AS (
    SELECT
        "Class"
        ,"Class ID"
        ,"Class Name"
        ,"Subsidiary"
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
        ,"Fiscal Year"
        ,"Fiscal Year (Number)"
        ,"Current Fiscal Year"
        ,"Fiscal Month"
        ,"Fiscal Month (Number)"
        ,"Days In Fiscal Month"
        ,"Date"
        ,"First Date In Fiscal Week"
        ,"First Date In Fiscal Month"
        ,"Fiscal Year And Period (Number)"
        ,"Monthly Price"
        ,"Monthly Price USD"
        ,"Daily Price"
        ,"Daily Price USD"
        ,"Currency"
        ,"Rate"
        ,"Account"
        ,"File Name" AS "ASP File Name"
        ,TO_DATE(TO_CHAR(TO_DATE(RIGHT(SUBSTRING("File Name", 1, LENGTH("File Name") - 4), 8),'YYYYMMDD'),'YYYY-MM-DD')) AS "ASP File Name Date"
        ,"Updated At"
    FROM currency_conversion
)

-- Final result set
SELECT *
FROM column_ordering