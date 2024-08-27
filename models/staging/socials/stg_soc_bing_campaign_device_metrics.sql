{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        SELECT 
            "TIMEPERIOD" AS "Time Period"
            ,"ACCOUNTNAME" AS "Account Name"
            ,"ACCOUNTNUMBER" AS "Account Number"
            ,"ACCOUNTID" AS "Account ID"
            ,"ACCOUNTSTATUS" AS "Account Status"
            ,"CAMPAIGNSTATUS" AS "Campaign Status"
            ,"CAMPAIGNNAME" AS "Campaign Name"
            ,"CAMPAIGNID" AS "Campaign ID"
            ,"CAMPAIGNLABELS" AS "Campaign Labels"
            ,"CUSTOMERID" AS "Customer ID"
            ,"CUSTOMERNAME" AS "Customer Name"
            ,"DEVICETYPE" AS "Device Type"
            ,"CURRENCYCODE" AS "Currency Code"
            ,"IMPRESSIONS" AS "Impressions"
            ,"CLICKS" AS "Clicks"
            ,"CTR" AS "CTR"
            ,"AVERAGECPC" AS "Average Cost Per Click"
            ,"SPEND" AS "Spend"
            ,"AVERAGEPOSITION" AS "Average Position"
            ,"CONVERSIONS" AS "Conversions"
            ,"COSTPERCONVERSION" AS "Cost Per Conversion"
            ,"QUALITYSCORE" AS "Quality Score"
            ,"ASSISTS" AS "Assists"
            ,"REVENUE" AS "Revenue"
            ,"CONVERSIONRATE" AS "Conversion Rate"
        FROM bos_db.raw.bing_campaign_device_metrics
    )
    SELECT *
    FROM source