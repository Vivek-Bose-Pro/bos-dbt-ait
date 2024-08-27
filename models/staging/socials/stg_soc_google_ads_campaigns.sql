{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        SELECT 
            "CAMPAIGNBUDGET_TOTALAMOUNTMICROS" AS "Campaign Budget Total Amount Micros"
            ,"CAMPAIGN_ACCESSIBLEBIDDINGSTRATEGY" AS "Campaign Accessible Bidding Strategy"
            ,"CAMPAIGN_ADSERVINGOPTIMIZATIONSTATUS" AS "Campaign Ad Serving Optimization Status"
            ,"CAMPAIGN_ADVERTISINGCHANNELSUBTYPE" AS "Campaign Advertising Channel Subtype"
            ,"CAMPAIGN_ADVERTISINGCHANNELTYPE" AS "Campaign Advertising Channel Type"
            ,"CAMPAIGN_BASECAMPAIGN" AS "Campaign Base Campaign"
            ,"CAMPAIGN_BIDDINGSTRATEGY" AS "Campaign Bidding Strategy"
            ,"CAMPAIGN_BIDDINGSTRATEGYTYPE" AS "Campaign Bidding Strategy Type"
            ,"CAMPAIGN_CAMPAIGNBUDGET" AS "Campaign Campaign Budget"
            ,"CAMPAIGN_ENDDATE" AS "Campaign End Date"
            ,"CAMPAIGN_EXCLUDEDPARENTASSETFIELDTYPES" AS "Campaign Excluded Parent Asset Field Types"
            ,"CAMPAIGN_EXPERIMENTTYPE" AS "Campaign Experiment Type"
            ,"CAMPAIGN_FINALURLSUFFIX" AS "Campaign Final URL Suffix"
            ,"CAMPAIGN_FREQUENCYCAPS" AS "Campaign Frequency Caps"
            ,"CAMPAIGN_ID" AS "Campaign ID"
            ,"CAMPAIGN_LABELS" AS "Campaign Labels"
            ,"CAMPAIGN_MANUALCPM" AS "Campaign Manual CPM"
            ,"CAMPAIGN_MANUALCPV" AS "Campaign Manual CPV"
            ,"CAMPAIGN_NAME" AS "Campaign Name"
            ,"CAMPAIGN_OPTIMIZATIONSCORE" AS "Campaign Optimization Score"
            ,"CAMPAIGN_PAYMENTMODE" AS "Campaign Payment Mode"
            ,"CAMPAIGN_RESOURCENAME" AS "Campaign Resource Name"
            ,"CAMPAIGN_SERVINGSTATUS" AS "Campaign Serving Status"
            ,"CAMPAIGN_STARTDATE" AS "Campaign Start Date"
            ,"CAMPAIGN_STATUS" AS "Campaign Status"
            ,"CAMPAIGN_TARGETCPM" AS "Campaign Target CPM"
            ,"CAMPAIGN_TRACKINGURLTEMPLATE" AS "Campaign Tracking URL Template"
            ,"CAMPAIGN_URLCUSTOMPARAMETERS" AS "Campaign URL Custom Parameters"
            ,"CAMPAIGN_VIDEOBRANDSAFETYSUITABILITY" AS "Campaign Video Brand Safety Suitability"
            ,"CUSTOMER_DESCRIPTIVENAME" AS "Customer Descriptive Name"
            ,"CUSTOMER_ID" AS "Customer ID"
        FROM bos_db.raw.google_ads_campaigns
    )
    SELECT *
    FROM source