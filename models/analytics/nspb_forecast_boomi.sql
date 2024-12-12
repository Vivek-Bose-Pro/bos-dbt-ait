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
            WHEN "Class Name" = 'Installed' AND "Subsidiary ID" = '13' AND "Location ID" = '19' THEN '4'
            WHEN "Subsidiary ID" = '14' AND "Location ID" = '15' THEN '4'
            WHEN "Subsidiary ID" = '15' AND "Location ID" = '15' THEN '4'
            ELSE "Subsidiary ID"
        END AS "NetSuite Subsidiary Internal ID"
        ,CASE
            WHEN "Class Name" = 'Installed' AND "Subsidiary ID" = '13' AND "Location ID" = '19' THEN '16'
            ELSE "Location ID"
        END AS "NetSuite Location Internal ID"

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

        ,"Item Internal ID" AS "NetSuite Item Internal ID"
        ,1 AS "NetSuite Unit of Measure Internal ID"
        ,"First Date In Calendar Week" AS "Week Start Date"
        ,"Relationship ID"
        ,"Daily Quantity" AS "Quantity"
        ,"Updated At"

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
    FROM {{ref('stg_nspb_forecast_quantity')}}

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
        ,"Max Updated At"
    FROM updated_at_join
    GROUP BY ALL
)

-- Final result set. Order by various columns
SELECT *
FROM column_ordering
ORDER BY "NetSuite Subsidiary Internal ID" ASC, "NetSuite Location Internal ID" ASC, "NetSuite Item Internal ID" ASC, "Week Start Date" ASC, "Day Of The Week" ASC