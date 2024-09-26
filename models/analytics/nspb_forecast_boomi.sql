{{config(enabled=true)}}

WITH source AS (
    SELECT
        --"Class"
        --,"Class ID"
        --,"Class Name"
        --,"Subsidiary"
        --,"Subsidiary ID" AS "Old Subsidiary ID"
        CASE
            WHEN "Class Name" = 'Installed' AND "Subsidiary ID" = '13' AND "Location ID" = '19' AND "Relationship ID" = '364' THEN '4'
            WHEN "Subsidiary ID" = '14' AND "Location ID" = '15' AND "Relationship ID" = '302' THEN '4'
            WHEN "Subsidiary ID" = '15' AND "Location ID" = '15' AND "Relationship ID" = '358' THEN '4'
            ELSE "Subsidiary ID"
        END AS "NetSuite Subsidiary Internal ID"
        --,"Location"
        --,"Location ID" AS "Old Location ID"
        ,CASE
            WHEN "Class Name" = 'Installed' AND "Subsidiary ID" = '13' AND "Location ID" = '19' AND "Relationship ID" = '364' THEN '16'
            ELSE "Location ID"
        END AS "NetSuite Location Internal ID"
        --,"Department"
        --,"Tracker"
        --,"Item"
        ,"Item Internal ID" AS "NetSuite Item Internal ID"
        ,"Dimension Unit ID" AS "NetSuite Dimension Unit of Measure Internal ID"
        ,"Weight Unit ID" AS "NetSuite Weight Unit of Measure Internal ID"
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
        --,"Relationship"
        --,"Relationship ID"
        --,"Version"
        --,"Scenario"
        --,"Currency"
        --,"Fiscal Year"
        --,"Fiscal Month"
        --,"Fiscal Month (Number)"
        --,"Days In Fiscal Month"
        --,"Monthly Quantity"
        ,"Daily Quantity" AS "Quantity"
        --,"Account"
        --,"File Name"
        --,"Updated At"
    FROM {{ref('stg_nspb_forecast')}}
)

SELECT *
FROM source
ORDER BY "NetSuite Subsidiary Internal ID" DESC, "NetSuite Location Internal ID" DESC, "NetSuite Item Internal ID" DESC, "Week Start Date" DESC
--WHERE 
--    "Class Name" = 'Installed' 
--    AND "Subsidiary" = 'SUB_13' 
--    AND "Relationship ID" = 'TReg'