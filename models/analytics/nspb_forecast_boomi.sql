/* ------------------------------------------------
---
--- Name: Hunter Reilly
--- Date: 2024-12-11
--- Description: This model takes the quantity data
--- from the NSPB export and readies it for import
--- into Boomi.
---
------------------------------------------------ */


{{config(enabled=true)}}


-- Pull source data and complete additional transformation steps
WITH source AS (
    SELECT

        -- Specific remapping needed for this export
        CASE
            WHEN tbl2."Product Market" = 'Installed' AND tbl1."Subsidiary ID" = '13' AND tbl1."Location ID" = '19' THEN '4'
            WHEN tbl1."Subsidiary ID" = '14' AND tbl1."Location ID" = '15' THEN '4'
            WHEN tbl1."Subsidiary ID" = '15' AND tbl1."Location ID" = '15' THEN '4'
            ELSE tbl1."Subsidiary ID"
        END AS "NetSuite Subsidiary Internal ID"
        ,CASE
            WHEN tbl2."Product Market" = 'Installed' AND tbl1."Subsidiary ID" = '13' AND tbl1."Location ID" = '19' THEN '16'
            ELSE tbl1."Location ID"
        END AS "NetSuite Location Internal ID"

        -- Fastest way I could figure out to convert from a date to a full day name
        ,CASE 
            WHEN DAYNAME(TO_DATE(tbl1."Date")) = 'Mon' THEN 'Monday'
            WHEN DAYNAME(TO_DATE(tbl1."Date")) = 'Tue' THEN 'Tuesday'
            WHEN DAYNAME(TO_DATE(tbl1."Date")) = 'Wed' THEN 'Wednesday'
            WHEN DAYNAME(TO_DATE(tbl1."Date")) = 'Thu' THEN 'Thursday'
            WHEN DAYNAME(TO_DATE(tbl1."Date")) = 'Fri' THEN 'Friday'
            WHEN DAYNAME(TO_DATE(tbl1."Date")) = 'Sat' THEN 'Saturday'
            WHEN DAYNAME(TO_DATE(tbl1."Date")) = 'Sun' THEN 'Sunday'
        END AS "Day Of The Week"

        ,tbl1."Item Internal ID" AS "NetSuite Item Internal ID"
        ,1 AS "NetSuite Unit of Measure Internal ID"
        ,tbl1."First Date In Calendar Week" AS "Week Start Date"
        ,tbl1."Relationship ID"
        ,tbl1."Daily Quantity" AS "Quantity"
        ,tbl1."Updated At"

        -- Columns needed for potential future testing
        --,"Class"
        --,"Class ID"
        --,"Class Name"
        --,"Subsidiary"
        --,"Subsidiary ID" AS "Old Subsidiary ID"
        --,"Location"
        --,"Location ID" AS "Old Location ID"
        --,"Department"
        --,"Tracker"
        --,"Item"
        --,"Relationship"
        --,"Version"
        --,"Scenario"
        --,"Currency"
        --,"Fiscal Year"
        --,"Fiscal Month"
        --,"Fiscal Month (Number)"
        --,"Days In Fiscal Month"
        --,"Monthly Quantity"
        --,"Account"
        --,"File Name"
    FROM {{ref('stg_nspb_boomi_forecast_quantity')}} tbl1
    LEFT JOIN {{ref('sum_dim_items')}} tbl2 ON tbl1."Item External ID" = tbl2."Item"

    -- "File Order" (derived in the quantity staging model) is set equal to 1 here because we
    -- only want to pull the freshest data into the final Boomi output
    WHERE "File Order" = 1
)

-- Simply grabs the maximum "Updated At" from the data
,most_recent_updated_at AS (
    SELECT MAX("Updated At") AS "Max Updated At"
    FROM source
)

-- Appends the max "Updated At" value to every row in the source
,updated_at_join AS (
    SELECT *
    FROM source
    LEFT JOIN most_recent_updated_at
)

-- Grab only the necessary columns, SUM quantity data so a each day only has one quantity value
-- (per location, subsidiary, and item), then round the output of this to the nearest 0.1
,column_ordering AS (
    SELECT
        "NetSuite Subsidiary Internal ID"
        ,"NetSuite Location Internal ID"
        ,"NetSuite Item Internal ID"
        ,"NetSuite Unit of Measure Internal ID"
        ,"Week Start Date"
        ,"Day Of The Week"
        ,ROUND(SUM("Quantity"), 1) AS "Quantity"
        ,"Max Updated At" + INTERVAL '4 second' AS "Max Updated At"
    FROM updated_at_join
    GROUP BY ALL
)

-- Final result set. Order by various columns
SELECT *
FROM column_ordering
ORDER BY "NetSuite Subsidiary Internal ID" ASC, "NetSuite Location Internal ID" ASC, "NetSuite Item Internal ID" ASC, "Week Start Date" ASC, "Day Of The Week" ASC