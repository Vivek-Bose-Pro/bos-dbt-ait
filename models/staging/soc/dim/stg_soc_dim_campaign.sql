    {{config(schema='STAGING',enabled=false)}}

WITH Campaign AS(
        SELECT DISTINCT
            MIN(CAST("Time Period" AS Date)) AS "Campaign Start Date"
            ,MAX(CAST("Time Period" AS Date)) AS "Campaign End Date"
            ,"Campaign ID"
            ,"Campaign Name"
            ,"Campaign Status"
            ,"Account ID"
            ,"Campaign Type"
            ,"Campaign Labels" AS "Objective"
        FROM {{ref('stg_soc_bing_ads_campaign_performance')}}
        GROUP BY 
            "Campaign ID"
            ,"Campaign Name"
            ,"Campaign Status"
            ,"Account ID"
            ,"Campaign Type"
            ,"Campaign Labels"
    UNION
        SELECT 
            CAST("Campaign Start Date" AS Date) AS "Campaign Start Date"
            ,CAST("Campaign End Date" AS Date) AS "Campaign End Date"
            ,"Campaign ID"
            ,"Campaign Name"
            ,"Campaign Status"
            ,"Customer ID" AS "Account ID"
            ,"Campaign Advertising Channel Type" AS "Campaign Type"
            ,"Campaign Experiment Type" AS "Objective"
        FROM {{ref('stg_soc_google_ads_campaigns')}}
    UNION
        SELECT
            CAST((TO_TIMESTAMP("Run Schedule Start" / 1000)) AS DATE) AS "Compaign Start Date"
            ,CAST((TO_TIMESTAMP("Run Schedule End" / 1000)) AS DATE) AS "Campaign End Date"
            ,"ID" AS "Campaign ID"
            ,"Name" AS "Campaign Name"
            ,"Status" AS "Campaign Status"
            ,RIGHT("Account", 9) AS "Account ID"
            ,"Type" AS "Campaign Type"
            ,"Objective Type" AS "Objective"
        FROM {{ref('stg_soc_linkedin_ads_campaigns')}}
    UNION
        SELECT
            CAST(LEFT("Start Time",10) AS DATE) AS "Campaign Start Date"
            ,CAST(LEFT("Stop Time",10) AS DATE) AS "Campaign End Date"
            ,"Campaign ID"
            ,"Campaign Name"
            ,"Status" AS "Campaign Status"
            ,"Account ID"
            ,null AS "Type"
            ,"Objective"
        FROM {{ref('stg_soc_fb_ads_campaigns')}}
)
SELECT * FROM Campaign