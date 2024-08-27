    {{config(schema='STAGING',enabled=false)}}

WITH marketing_spend AS(
        SELECT 
            TO_VARCHAR("Account ID") AS "Account ID"
            ,"Campaign ID"
            ,"Campaign Name"
            ,CAST("Time Period" AS DATE) AS "Date" 
            ,SUM("Spend") AS "Marketing Spend"
        FROM {{ref('stg_soc_fact_bing_ads_performance')}}
        GROUP BY "Account ID", "Date"
    UNION
        SELECT 
            TO_VARCHAR("Customer ID") AS "Account ID"
            ,CAST("Segments Date" AS DATE) AS "Date"
            ,SUM("Cost Micros") as "Marketing Spend"
        FROM {{ref('stg_soc_fact_google_ads_performance')}}
        GROUP BY "Account ID", "Date"
    UNION
        SELECT
            TO_VARCHAR("Account ID") AS "Account ID"
            ,CAST("End Date" AS DATE) AS "Date"
            ,SUM("Cost in Local Currency") AS "Marketing Spend"
        FROM {{ref('stg_soc_fact_linkedin_performance')}}
        GROUP BY "Account ID", "Date"
    UNION
        SELECT
            TO_VARCHAR("Account ID") AS "Account ID"
            ,CAST(LEFT("Stop Time",10) AS DATE) AS "Date"
            ,SUM("Lifetime Budget")-SUM("Budget Remaining") AS "Marketing Spend"
        FROM {{ref('stg_soc_fb_ads_campaigns')}}
        GROUP BY "Account ID", "Date"
)
SELECT * FROM marketing_spend
ORDER BY "Date" DESC