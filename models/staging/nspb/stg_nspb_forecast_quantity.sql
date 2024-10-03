{{config(schema='STAGING',enabled=true)}}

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
        ,"FILENAME" AS "File Name"
        ,"UPDATEDAT" AS "Updated At"
    FROM BOS_DB.RAW.BOS_NSPB_FORECAST
    WHERE "Account" <> 'SalesPriceInput'
)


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
    --WHERE "Month" = 'TP2' AND "Item" = 'I_812862-3110' AND "Location" = 'LOC_21' AND "Subsidiary" = 'SUB_12'
)


,fiscal_calendar_join AS (
    SELECT 
        tbl1.*
        ,tbl2."Fiscal Month"
        ,tbl2."Days In Fiscal Month"
        ,tbl2."Date"
        ,tbl2."First Date In Fiscal Week"
    FROM (
        SELECT
            *
            ,SUBSTRING("Month", 3) AS "Fiscal Month (Number)"
        FROM table_unpivot
    ) tbl1
    LEFT JOIN {{ref('fiscal_calendar')}} tbl2 ON tbl1."Fiscal Year" = tbl2."Fiscal Year" AND tbl1."Fiscal Month (Number)" = tbl2."Fiscal Month (Number)"
)


,daily_quantity_calculation AS (
    SELECT 
        *
        ,"Monthly Quantity" / NULLIF("Days In Fiscal Month", 0) AS "Daily Quantity"
    FROM fiscal_calendar_join
)


,class_join AS (
    SELECT
        tbl1."Class"
        ,tbl1."Class ID"
        ,tbl2."Product Market" AS "Class Name"
        ,tbl2."ID" AS "Item Internal ID"
        ,tbl2."Dimension Unit ID"
        ,tbl2."Weight Unit ID"
        ,tbl1."Subsidiary"
        ,tbl1."Subsidiary ID"
        ,tbl1."Location"
        ,tbl1."Location ID"
        ,tbl1."Department"
        ,tbl1."Tracker"
        ,tbl1."Item"
        ,tbl1."Item ID"
        ,tbl1."Relationship"
        ,tbl1."Relationship ID"
        ,tbl1."Version"
        ,tbl1."Scenario"
        ,tbl1."Currency"
        ,tbl1."Fiscal Year"
        ,tbl1."Fiscal Month"
        ,tbl1."Fiscal Month (Number)"
        ,tbl1."Days In Fiscal Month"
        ,tbl1."Date"
        ,tbl1."First Date In Fiscal Week"
        ,tbl1."Monthly Quantity"
        ,tbl1."Daily Quantity"
        ,tbl1."Account"
        ,tbl1."File Name"
        ,tbl1."Updated At"
    FROM daily_quantity_calculation tbl1
    LEFT JOIN {{ref('sum_dim_items')}} tbl2 ON tbl1."Item ID" = tbl2."Item"
)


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
        ,"Currency"
        ,"Fiscal Year"
        ,"Fiscal Month"
        ,"Fiscal Month (Number)"
        ,"Days In Fiscal Month"
        ,"Date"
        ,"First Date In Fiscal Week"
        ,"Monthly Quantity"
        ,"Daily Quantity"
        ,"Account"
        ,"File Name"
        ,"Updated At"
    FROM class_join
)


SELECT *
FROM table_unpivot--column_ordering
--WHERE "Date" = '2025-05-09' AND "Item" = 'I_812862-3110' AND "Location" = 'LOC_21' AND "Subsidiary" = 'SUB_12'
--WHERE "Class ID" = 235 --INSTALLED per ns_ad_dim_classification
--WHERE "Class ID" = 236 --PORTABLE per ns_ad_dim_classification