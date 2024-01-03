    {{config(schema='STAGING',enabled=true)}}

WITH Channel AS(
        SELECT DISTINCT
            "Account Name"
            ,TO_VARCHAR("Account ID") AS "Account ID"
            ,UPPER("Account Status") AS "Account Status"
            , 'Bing' AS "Channel"
        FROM {{ref('stg_soc_fact_bing_ads_performance')}}
    UNION
        SELECT 
            "Customer Descriptive Name" AS "Account Name"
            ,TO_VARCHAR("Customer ID") AS "Account ID"
            , NULL as "Status"
            , 'Google' AS "Channel"
        FROM {{ref('stg_soc_google_ads_customers')}}
    UNION
        SELECT
            "Name" AS "Account Name"
            ,TO_VARCHAR("ID") AS "Account ID"
            ,"Status" AS "Account Status"
            , 'LinkedIn' AS "Channel"
        FROM {{ref('stg_soc_linkedin_ads_accounts')}}
    UNION
        SELECT
            "Account Name" AS "Account Name"
            ,TO_VARCHAR("Account ID")
            ,CASE 
                WHEN "Account Status" = 1 THEN 'ACTIVE'
                WHEN "Account Status" = 0 THEN 'INACTIVE'
                ELSE NULL
            END AS "Account Status"
            , 'Facebook' AS "Channel"
        FROM {{ref('stg_soc_fb_ads_ad_account')}}
    UNION
        SELECT
            "Name" AS "Account Name"
            ,TO_VARCHAR("ID") AS "Account ID"
            ,NULL AS "Account Status"
            ,'Instagram' AS "Channel"
        FROM {{ref('stg_soc_ig_accounts')}}
    UNION
        SELECT
            "Name" AS "Account Name"
            , TO_VARCHAR("ID") AS "Account ID"
            , NULL AS "Account Status"
            , 'Twitter' AS "Channel"
        FROM {{ref('stg_soc_twitter_entity_accounts')}}
)
SELECT * FROM Channel