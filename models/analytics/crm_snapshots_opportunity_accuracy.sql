{{config(materialized='incremental',enabled=true)}}

WITH current_fiscal_month AS (
    SELECT "Fiscal Month Index"
    FROM {{ref('fiscal_calendar')}}
    WHERE "Date" = CURRENT_DATE
)

,min_fiscal_month AS (
    SELECT "Fiscal Month Index" - 1 AS "Minimum Fiscal Month"
    FROM current_fiscal_month
)

,max_fiscal_month AS (
    SELECT "Fiscal Month Index" + 4 AS "Maximum Fiscal Month"
    FROM current_fiscal_month
)

,opportunity_accuracy_data_snapshot AS (
    SELECT 
        CURRENT_DATE AS "Snapshot Date"
        ,Opportunities."Opportunity Id"
        ,Opportunities."Opportunity"
        ,Opportunities."Potential Customer Id"
        ,Opportunities."Estimated Revenue (TC)"
        ,Opportunities."Actual Revenue (TC)"
        ,Opportunities."Owner Id"
        ,Opportunities."Status"
        ,Opportunities."Probability"
        ,Opportunities."Estimated Close Date"
        ,Opportunities."Actual Close Date"
        ,Opportunities."Currency"
        ,Opportunities."Territory Id"
        ,Opportunities."Territory"
        ,CASE 
                WHEN FC."Fiscal Month Index" = (SELECT * FROM current_fiscal_month) 
                    THEN 'Yes'
                ELSE 'No' 
            END AS "Forecast for Snapshot Month"
    FROM {{ref('crm_opportunities_summary')}} AS Opportunities
    INNER JOIN {{ref('fiscal_calendar')}} AS FC
        ON FC."Date" = Opportunities."Estimated Close Date"
        AND FC."Fiscal Month Index" BETWEEN (SELECT * FROM min_fiscal_month) AND (SELECT * FROM max_fiscal_month) 
    WHERE 
        Opportunities."Row Number" = 1  
        AND Opportunities."Status" IN ('Open', 'Won')
)

SELECT *
FROM opportunity_accuracy_data_snapshot
--WHERE (SELECT MAX("Snapshot Date") FROM ANALYTICS.CRM_SNAPSHOTS_OPPORTUNITY_ACCURACY) != CURRENT_DATE
    --AND (SELECT "Day Of Fiscal Month" FROM {{ref('fiscal_calendar')}} WHERE "Date" = CURRENT_DATE) = 2