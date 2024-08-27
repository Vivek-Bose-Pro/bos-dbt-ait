{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        SELECT 
            "ADGROUP_ADROTATIONMODE" AS "Ad Group Ad Rotation Mode"
            ,"ADGROUP_BASEADGROUP" AS "Ad Group Base Adgroup"
            ,"ADGROUP_CAMPAIGN" AS "Ad Group Campaign"
            ,"ADGROUP_CPCBIDMICROS" AS "Ad Group CPC Bid Micros"
            ,"ADGROUP_CPMBIDMICROS" AS "Ad Group CPM Bid Micros"
            ,"ADGROUP_CPVBIDMICROS" AS "Ad Group CPV Bid Micros"
            ,"ADGROUP_DISPLAYCUSTOMBIDDIMENSION" AS "Ad Group Display Custom Bid Dimension"
            ,"ADGROUP_EFFECTIVETARGETCPAMICROS" AS "Ad Group Effective Target CPA Micros"
            ,"ADGROUP_EFFECTIVETARGETCPASOURCE" AS "Ad Group Effective Target CPA Source"
            ,"ADGROUP_EFFECTIVETARGETROAS" AS "Ad Group Effective Target ROAS"
            ,"ADGROUP_EFFECTIVETARGETROASSOURCE" AS "Ad Group Effective Target ROAS Source"
            ,"ADGROUP_EXCLUDEDPARENTASSETFIELDTYPES" AS "Ad Group Excluded Parent Asset Field Types"
            ,"ADGROUP_EXPLORERAUTOOPTIMIZERSETTING_OPTIN" AS "Ad Group Explore Auto Optimizer Setting Optin"
            ,"ADGROUP_FINALURLSUFFIX" AS "Ad Group Final URL Suffix"
            ,"ADGROUP_ID" AS "Ad Group ID"
            ,"ADGROUP_LABELS" AS "Ad Group Labels"
            ,"ADGROUP_NAME" AS "Ad Group Name"
            ,"ADGROUP_PERCENTCPCBIDMICROS" AS "Ad Group Percent CPC Bid Micros"
            ,"ADGROUP_RESOURCENAME" AS "Ad Group Resource Name"
            ,"ADGROUP_STATUS" AS "Ad Group Status"
            ,"ADGROUP_TARGETCPAMICROS" AS "Ad Group Target CPA Micros"
            ,"ADGROUP_TARGETCPMMICROS" AS "Ad Group Target CPM Micros"
            ,"ADGROUP_TARGETROAS" AS "Ad Group Target ROAS"
            ,"ADGROUP_TARGETINGSETTING_TARGETRESTRICTIONS" AS "Ad Group Targeting Setting Target Restrictions"
            ,"ADGROUP_TRACKINGURLTEMPLATE" AS "Ad Group Tracking URL Template"
            ,"ADGROUP_TYPE" AS "Ad Group Type"
            ,"ADGROUP_URLCUSTOMPARAMETERS" AS "Ad Group URL Custom Parameters"
            ,"CAMPAIGN_ID" AS "Campaign ID"
            ,"CUSTOMER_DESCRIPTIVENAME" AS "Customer Descriptive Name"
            ,"CUSTOMER_ID" AS "Customer ID"
        FROM bos_db.raw.google_ads_ad_groups
    )
    SELECT *
    FROM source