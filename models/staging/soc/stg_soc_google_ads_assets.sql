{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        SELECT 
            "ADGROUPAD_AD_ID" AS "Ad Group Ad ID"
            ,"ASSET_BOOKONGOOGLEASSET" AS "Asset Book On Google Asset"
            ,"ASSET_FINALMOBILEURLS" AS "Asset Final Mobile URLs"
            ,"ASSET_FINALURLSUFFIX" AS "Asset Final URL Suffix"
            ,"ASSET_FINALURLS" AS "Asset Final URLs"
            ,"ASSET_ID" AS "Asset ID"
            ,"ASSET_IMAGEASSET_FILESIZE" AS "Asset Image Asset File Size"
            ,"ASSET_IMAGEASSET_MIMETYPE" AS "Asset Image Asset Mime Type"
            ,"ASSET_NAME" AS "Asset Name"
            ,"ASSET_PROMOTIONASSET_ENDDATE" AS "Asset Promotion Asset End Date"
            ,"ASSET_PROMOTIONASSET_OCCASION" AS "Asset Promotion Asset Occasion"
            ,"ASSET_PROMOTIONASSET_PROMOTIONTARGET" AS "Asset Promotion Asset Promotion Target"
            ,"ASSET_PROMOTIONASSET_STARTDATE" AS "Asset Promotion Asset Start Date"
            ,"ASSET_RESOURCENAME" AS "Asset Resource Name"
            ,"ASSET_TEXTASSET_TEXT" AS "Asset Text Asset Text"
            ,"ASSET_TRACKINGURLTEMPLATE" AS "Asset Tracking URL Template"
            ,"ASSET_TYPE" AS "Asset Type"
            ,"ASSET_URLCUSTOMPARAMETERS" AS "Asset URL Custom Parameters"
            ,"ASSET_YOUTUBEVIDEOASSET_YOUTUBEVIDEOID" AS "Asset YouTube Video Asset YouTube Video ID"
            ,"ASSET_YOUTUBEVIDEOASSET_YOUTUBEVIDEOTITLE" AS "Asset YouTube Video Asset YouTube Video Title"
            ,"CUSTOMER_DESCRIPTIVENAME" AS "Customer Descriptive Name"
            ,"CUSTOMER_ID" AS "Customer ID"
        FROM bos_db.raw.google_ads_assets
    )
    SELECT *
    FROM source