{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        SELECT 
            "ACCOUNTNAME" AS "Account Name"
            ,"ACCOUNTNUMBER" AS "Account Number"
            ,"ACCOUNTID" AS "Account ID"
            ,"TIMEPERIOD" AS "Time Period"
            ,"CAMPAIGNSTATUS" AS "Campaign Status"
            ,"CAMPAIGNNAME" AS "Campaign Name"
            ,"CAMPAIGNID" AS "Campaign ID"
            ,"CURRENCYCODE" AS "Currency Code"
            ,"IMPRESSIONS" AS "Impressions"
            ,"CLICKS" AS "Clicks"
            ,"CTR" AS "CTR"
            ,"AVERAGECPC" AS "Average Cost Per Click"
            ,"SPEND" AS "Spend"
            ,"AVERAGEPOSITION" AS "Average Position"
            ,"CONVERSIONS" AS "Conversions"
            ,"COSTPERCONVERSION" AS "Cost Per Conversion"
            ,"DEVICETYPE" AS "Device Type"
            ,"DEVICEOS" AS "Device OS"
            ,"QUALITYSCORE" AS "Quality Score"
            ,"ASSISTS" AS "Assists"
            ,"REVENUE" AS "Revenue"
            ,"CUSTOMERID" AS "Customer ID"
            ,"CUSTOMERNAME" AS "Customer Name"
            ,"CAMPAIGNLABELS" AS "Campaign Labels"
            ,"ACCOUNTSTATUS" AS "Account Status"
            ,"CONVERSIONRATE" AS "Conversion Rate"
            ,"CAMPAIGNTYPE" AS "Campaign Type"
            ,"_RIVERY_RIVER_ID" AS "Rivery River ID"
            ,"_RIVERY_RUN_ID" AS "Rivery Run ID"
            ,"_RIVERY_LAST_UPDATE" AS "Rivery Last Update"
        FROM bos_db.raw.bing_ads_campaign_performance
    )
    SELECT *
    FROM source