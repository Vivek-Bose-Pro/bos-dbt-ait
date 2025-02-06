{{config(materialized='incremental',enabled=true)}}

WITH current_fiscal_month AS (
    SELECT "Fiscal Month Index"
    FROM {{ref('fiscal_calendar')}}
    WHERE "Date" = CURRENT_DATE
)

,max_fiscal_month AS (
    SELECT "Fiscal Month Index" + 12 AS "Max Fiscal Month"
    FROM current_fiscal_month
)

,current_fiscal_year AS (
    SELECT "Fiscal Year (Number)"
    FROM {{ref('fiscal_calendar')}}
    WHERE "Date" = CURRENT_DATE
)

,open_opportunities_data_snapshot AS (
    SELECT 
        CURRENT_DATE AS "Snapshot Date"
        ,Opportunities."Opportunity Id"
        ,Opportunities."Opportunity"
        ,Opportunities."Estimated Close Date"
        ,FC."Fiscal Year (Number)" AS "Estimated Close Date Fiscal Year"
        ,FC."Fiscal Month (Number)" AS "Estimated Close Date Fiscal Month"
        ,Opportunities."Currency"
        ,Opportunities."Owner Id"
        ,Opportunities."Owner"
        ,Opportunities."Territory Id"
        ,Opportunities."Territory"
        ,Opportunities."Potential Customer Id"
        ,Opportunities."Potential Customer"
        ,Opportunities."Opportunity Type"
        ,Opportunities."Probability"
        ,Opportunities."Revenue Type"
        ,Opportunities."Estimated Revenue Scaling Factor"
        ,Opportunities."Item"
        ,Opportunities."Amount Net (TC)"
        ,Opportunities."Row Number"
        ,Opportunities."Source"
        ,CASE 
            WHEN FC."Fiscal Month Index" = (SELECT * FROM current_fiscal_month)
                THEN 'Yes'
            ELSE 'No' 
        END AS "Forecast for Snapshot Month"
        ,CASE 
            WHEN FC."Fiscal Year (Number)" = (SELECT * FROM current_fiscal_year)
                THEN 'Yes'
            ELSE 'No'
        END AS "Forecast for Snapshot Year"           
    FROM {{ref('crm_opportunities_summary')}} AS Opportunities
    INNER JOIN {{ref('fiscal_calendar')}} AS FC
        ON FC."Date" = Opportunities."Estimated Close Date"
        AND FC."Fiscal Year (Number)" >= (SELECT * FROM current_fiscal_year)
        AND FC."Fiscal Month Index" <= (SELECT * FROM max_fiscal_month)
    WHERE 
        "Status" = 'Open'
        AND Opportunities."Amount Net (TC)" <> 0
)

SELECT *
FROM open_opportunities_data_snapshot
--WHERE
--    (
--        (SELECT MAX("Snapshot Date") FROM ANALYTICS.CRM_SNAPSHOTS_OPEN_OPPORTUNITIES) != CURRENT_DATE)
--    AND (
--        DAYOFWEEK(CURRENT_DATE) = 4--7
--        OR CURRENT_DATE = (
--            SELECT "Last Date In Fiscal Month"
--            FROM {{ref('fiscal_calendar')}}
--            WHERE "Date" = CURRENT_DATE)
--    )