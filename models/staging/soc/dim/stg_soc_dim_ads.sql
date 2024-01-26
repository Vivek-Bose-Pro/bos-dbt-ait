    {{config(schema='STAGING',enabled=true)}}

WITH Ads AS(
        SELECT DISTINCT
            "Account ID"
            ,"Campaign ID"
            ,"Campaign Name"
            ,"Ad Group ID"
            ,"Ad Group Name"
            ,"Ad Group Status"
            ,"Ad ID"
            ,"Ad Type"
        FROM {{ref('stg_soc_bing_ads_ad_performance')}}
    UNION
        SELECT 
            "Ad Group"."Customer ID" AS "Account ID"
            ,"Ad Group"."Campaign ID"
            ,"Compaigns"."Campaign Name"
            ,"Ad Group"."Ad Group ID"
            ,"Ad Group"."Ad Group Name"
            ,"Ad Group"."Ad Group Status"
            ,"Ad"."Ad Group Ad ID" AS "Ad ID"
            ,"Ad"."Ad Group Ad Type" AS "Ad Type"
        FROM {{ref('stg_soc_google_ads_ad_groups')}} "Ad Group"
            RIGHT JOIN {{ref('stg_soc_google_ads_ad_group_ads')}} "Ad"
                ON "Ad Group"."Ad Group ID" = "Ad"."Ad Group ID"
            LEFT JOIN {{ref('stg_soc_google_ads_campaigns')}} "Compaigns"
                ON "Ad Group"."Campaign ID" =  "Compaigns"."Campaign ID"
    UNION
        SELECT
            RIGHT("Campaign Groups"."Account", 9) AS "Account ID"
            ,"Campaigns"."ID" AS "Campaign ID"
            ,"Campaigns"."Name" AS "Campaign Name"
            ,"Campaign Groups"."ID" AS "Ad Group ID"
            ,"Campaign Groups"."Name" AS "Ad Group Name"
            ,"Campaign Groups"."Status" AS "Ad Group Status"
            , NULL AS "Ad ID"
            , NULL AS "Ad Type"
        FROM {{ref('stg_soc_linkedin_ads_campaign_groups')}} "Campaign Groups"
            RIGHT JOIN {{ref('stg_soc_linkedin_ads_campaigns')}} "Campaigns"
            ON "Campaign Groups"."ID" = RIGHT("Campaigns"."Campaign Group",9)
    UNION
        SELECT
            "Campaigns"."Account ID"
            ,"Campaigns"."Campaign ID"
            ,"Campaigns"."Campaign Name"
            ,"Adsets"."Adset ID" AS "Ad Group ID"
            ,"Adsets"."Adset Name" AS "Ad Group Name"
            ,"Adsets"."Effective Status" AS "Ad Group Status"            
            , NULL AS "Ad ID"
            , NULL AS "Ad Type"
        FROM {{ref('stg_soc_fb_ads_adsets')}} "Adsets"
        LEFT JOIN {{ref('stg_soc_fb_ads_campaigns')}} "Campaigns"
        ON "Adsets"."Campaign ID" = "Campaigns"."Campaign ID"
)
SELECT * FROM Ads