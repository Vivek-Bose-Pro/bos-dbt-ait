    {{config(schema='STAGING',enabled=true)}}

WITH Campaign AS(
        SELECT DISTINCT
            "Campaign ID"
            ,"Campaign Name"
            ,"Campaign Status"
            ,"Account ID"
        FROM {{ref('stg_soc_fact_bing_ads_performance')}}
    UNION
        SELECT 
            "Campaign ID"
            ,"Campaign Name"
            ,"Campaign Status"
            ,"Customer ID" AS "Account ID"
        FROM {{ref('stg_soc_google_ads_campaigns')}}
    UNION
        SELECT
            "ID" AS "Campaign ID"
            ,"Name" AS "Campaign Name"
            ,"Status" AS "Campaign Status"
            ,RIGHT("Account", 9) AS "Account ID"
        FROM {{ref('stg_soc_linkedin_ads_campaigns')}}
    UNION
        SELECT
            "Campaign ID"
            ,"Campaign Name"
            ,"Status" AS "Campaign Status"
            ,"Account ID"
        FROM {{ref('stg_soc_fb_ads_campaigns')}}
)
SELECT * FROM Campaign