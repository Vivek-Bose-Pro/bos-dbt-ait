{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        SELECT 
            "ADGROUPAD_ADGROUP" AS "Ad Group Ad Group"
            ,"ADGROUPAD_ADSTRENGTH" AS "Ad Group Ad Strength"
            ,"ADGROUPAD_AD_ADDEDBYGOOGLEADS" AS "Ad Group Ad Added by Google Ads"
            ,"ADGROUPAD_AD_DEVICEPREFERENCE" AS "Ad Group Ad Device Preference"
            ,"ADGROUPAD_AD_DISPLAYURL" AS "Ad Group Ad Display URL"
            ,"ADGROUPAD_AD_FINALAPPURLS" AS "Ad Group Ad Final App URLs"
            ,"ADGROUPAD_AD_FINALMOBILEURLS" AS "Ad Group Ad Final Mobile URLs"
            ,"ADGROUPAD_AD_FINALURLSUFFIX" AS "Ad Group Ad Final URL Suffix"
            ,"ADGROUPAD_AD_FINALURLS" AS "Ad Group Ad Final URLs"
            ,"ADGROUPAD_AD_HOTELAD" AS "Ad Group Ad Hotel Ad"
            ,"ADGROUPAD_AD_ID" AS "Ad Group Ad ID"
            ,"ADGROUPAD_AD_IMAGEAD_IMAGEURL" AS "Ad Group Ad Image Ad Image URL"
            ,"ADGROUPAD_AD_IMAGEAD_NAME" AS "Ad Group Ad Image Ad Name"
            ,"ADGROUPAD_AD_IMAGEAD_PIXELHEIGHT" AS "Ad Group Ad Image Ad Pixel Height"
            ,"ADGROUPAD_AD_IMAGEAD_PIXELWIDTH" AS "Ad Group Ad Image Ad Pixel Width"
            ,"ADGROUPAD_AD_IMAGEAD_PREVIEWIMAGEURL" AS "Ad Group Ad Image Ad Preview Image URL"
            ,"ADGROUPAD_AD_IMAGEAD_PREVIEWPIXELWIDTH" AS "Ad Group Ad Image Ad Preview Pixel Width"
            ,"ADGROUPAD_AD_LEGACYAPPINSTALLAD" AS "Ad Group Ad Legacy App Install Ad"
            ,"ADGROUPAD_AD_NAME" AS "Ad Group Ad Name"
            ,"ADGROUPAD_AD_RESOURCENAME" AS "Ad Group Ad Resource Name"
            ,"ADGROUPAD_AD_SHOPPINGPRODUCTAD" AS "Ad Group Ad Shopping Product Ad"
            ,"ADGROUPAD_AD_SHOPPINGSMARTAD" AS "Ad Group Ad Shopping Smart Ad"
            ,"ADGROUPAD_AD_TRACKINGURLTEMPLATE" AS "Ad Group Ad Tracking URL Template"
            ,"ADGROUPAD_AD_TYPE" AS "Ad Group Ad Type"
            ,"ADGROUPAD_AD_URLCOLLECTIONS" AS "Ad Group Ad URL Collections"
            ,"ADGROUPAD_AD_URLCUSTOMPARAMETERS" AS "Ad Group Ad URL Custom Parameters"
            ,"ADGROUPAD_AD_VIDEOAD_DISCOVERY_DESCRIPTION2" AS "Ad Group Ad Video Ad Discovery Description 2"
            ,"ADGROUPAD_AD_VIDEOAD_MEDIAFILE" AS "Ad Group Ad Video Ad Media File"
            ,"ADGROUPAD_AD_VIDEORESPONSIVEAD_VIDEOS" AS "Ad Group Ad Video Responsive Ad Videos"
            ,"ADGROUPAD_LABELS" AS "Ad Group Ad Labels"
            ,"ADGROUPAD_RESOURCENAME" AS "Ad Group Ad Resource Name"
            ,"ADGROUPAD_STATUS" AS "Ad Group Ad Status"
            ,"ADGROUP_ID" AS "Ad Group ID"
            ,"CUSTOMER_DESCRIPTIVENAME" AS "Customer Descriptive Name"
            ,"CUSTOMER_ID" AS "Customer ID"
        FROM bos_db.raw.google_ads_ad_group_ads
    )
    SELECT *
    FROM source