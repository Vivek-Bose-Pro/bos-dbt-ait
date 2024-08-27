{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        SELECT 
            "TIMEPERIOD" AS "Time Period"
            ,"ACCOUNTNAME" AS "Account Name"
            ,"ACCOUNTNUMBER" AS "Account Number"
            ,"ACCOUNTID" AS "Account ID"
            ,"CAMPAIGNNAME" AS "Campaign Name"
            ,"CAMPAIGNID" AS "Campaign ID"
            ,"COUNTRY" AS "Country"
            ,"CURRENCYCODE" AS "Currency Code"
            ,"IMPRESSIONS" AS "Impressions"
            ,"CLICKS" AS "Clicks"
            ,"CTR" AS "CTR"
            ,"AVERAGECPC" AS "Average Cost Per Click"
            ,"SPEND" AS "Spend"
            ,"AVERAGEPOSITION" AS "Average Position"
            ,"ASSISTS" AS "Assists"
            ,"CONVERSIONS" AS "Conversions"
            ,"CONVERSIONRATE" AS "Conversion Rate"
            ,"REVENUE" AS "Revenue"
            ,"RETURNONADSPEND" AS "Return on Ad Spend"
            ,"COSTPERCONVERSION" AS "Cost Per Conversion"
            ,"COSTPERASSIST" AS "Cost Per Assist"
            ,"REVENUEPERCONVERSION" AS "Revenue Per Conversion"
            ,"REVENUEPERASSIST" AS "Revenue Per Assist"
        FROM bos_db.raw.bing_campaign_country_metrics
    )
    SELECT *
    FROM source