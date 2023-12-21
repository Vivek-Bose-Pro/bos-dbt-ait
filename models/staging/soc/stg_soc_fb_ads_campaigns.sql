{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        SELECT 
            "_IS_SKADNETWORK_ATTRIBUTION" AS "Is SKAdNetwork Attribution"
            ,"_BUDGET_REMAINING" AS "Budget Remaining"
            ,"_OBJECTIVE" AS "Objective"
            ,"_UPDATED_TIME" AS "Updated Time"
            ,"_CAN_CREATE_BRAND_LIFT_STUDY" AS "Can Create Brand Lift Study"
            ,"_TOPLINE_ID" AS "Topline ID"
            ,"_CREATED_TIME" AS "Created Time"
            ,"_SPECIAL_AD_CATEGORY" AS "Special Ad Category"
            ,"_LIFETIME_BUDGET" AS "Lifetime Budget"
            ,"_CAMPAIGN_ID" AS "Campaign ID"
            ,"_STOP_TIME" AS "Stop Time"
            ,"_STATUS" AS "Status"
            ,"_ACCOUNT_ID" AS "Account ID"
            ,"_START_TIME" AS "Start Time"
            ,"_CONFIGURED_STATUS" AS "Configured Status"
            ,"_BUYING_TYPE" AS "Buying Type"
            ,"_BUDGET_REBALANCE_FLAG" AS "Budget Rebalance Flag"
            ,"_SOURCE_CAMPAIGN_ID" AS "Source Campaign ID"
            ,"_SOURCE_CAMPAIGN__ID" AS "Source Campaign ID"
            ,"_EFFECTIVE_STATUS" AS "Effective Status"
            ,"_CAMPAGIN_NAME" AS "Campaign Name"
            ,"_BID_STRATEGY" AS "Bid Strategy"
            ,"_CAN_USE_SPEND_CAP" AS "Can Use Spend Cap"
            ,"_SMART_PROMOTION_TYPE" AS "Smart Promotion Type"
            ,"_RIVERY_RIVER_ID" AS "RIVERY River ID"
            ,"_RIVERY_RUN_ID" AS "RIVERY Run ID"
            ,"_RIVERY_LAST_UPDATE" AS "RIVERY Last Update"
        FROM bos_db.raw.fb_ads_campaigns
    )
    SELECT *
    FROM source