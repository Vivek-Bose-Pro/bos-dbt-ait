    {{config(schema='STAGING',enabled=true)}}

WITH Channel AS(
        SELECT DISTINCT
            "Account Name"
            ,TO_VARCHAR("Account ID") AS "Account ID"
            , 'Bing' AS "Channel"
        FROM {{ref('stg_soc_fact_bing_ads_performance')}}
    UNION
        SELECT 
            "Customer Descriptive Name" AS "Account Name"
            ,TO_VARCHAR("Customer ID") AS "Account ID"
            ,CASE
                WHEN "Account Name" LIKE '%YouTube%' THEN 'YouTube'
                ELSE 'Google'
             END 
            AS "Channel"
        FROM {{ref('stg_soc_google_ads_customers')}}
    UNION
        SELECT
            "Name" AS "Account Name"
            ,TO_VARCHAR("ID") AS "Account ID"
            , 'LinkedIn' AS "Channel"
        FROM {{ref('stg_soc_linkedin_ads_accounts')}}
    UNION
        SELECT
            "Account Name" AS "Account Name"
            ,TO_VARCHAR("Account ID")
            , 'Facebook' AS "Channel"
        FROM {{ref('stg_soc_fb_ads_ad_account')}}
    UNION
        SELECT
            "Name" AS "Account Name"
            ,TO_VARCHAR("ID") AS "Account ID"
            ,'Instagram' AS "Channel"
        FROM {{ref('stg_soc_ig_accounts')}}
    UNION
        SELECT
            "Name" AS "Account Name"
            , TO_VARCHAR("ID") AS "Account ID"
            , 'Twitter' AS "Channel"
        FROM {{ref('stg_soc_twitter_entity_accounts')}}
)
SELECT * FROM Channel