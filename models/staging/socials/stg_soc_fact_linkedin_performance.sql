{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        SELECT 
            "START_DATE" AS "Start Date"
            ,"END_DATE" AS "End Date"
            ,"ACCOUNT_ID" AS "Account ID"
            ,"ACCOUNT_NAME" AS "Account Name"
            ,"CAMPAIGN_GROUP_ID" AS "Campaign Group ID"
            ,"CAMPAIGN_GROUP_NAME" AS "Campaign Group Name"
            ,"CAMPAIGN_ID" AS "Campaign ID"
            ,"CAMPAIGN_NAME" AS "Campaign Name"
            ,"CREATIVE_ID" AS "Creative ID"
            ,"CREATIVE_NAME" AS "Creative Name"
            ,"VIDEOCOMPLETIONS" AS "Video Completions"
            ,"COMMENTS" AS "Comments"
            ,"COMMENTLIKES" AS "Comment Likes"
            ,"LANDINGPAGECLICKS" AS "Landing Page Clicks"
            ,"FOLLOWS" AS "Follows"
            ,"VIDEOFIRSTQUARTILECOMPLETIONS" AS "Video First Quartile Completions"
            ,"TEXTURLCLICKS" AS "Text URL Clicks"
            ,"IMPRESSIONS" AS "Impressions"
            ,"SENDS" AS "Sends"
            ,"SHARES" AS "Shares"
            ,"VIDEOMIDPOINTCOMPLETIONS" AS "Video Midpoint Completions"
            ,"VIDEOTHIRDQUARTILECOMPLETIONS" AS "Video Third Quartile Completions"
            ,"CLICKS" AS "Clicks"
            ,"TOTALENGAGEMENTS" AS "Total Engagements"
            ,"VIDEOVIEWS" AS "Video Views"
            ,"LIKES" AS "Likes"
            ,"OPENS" AS "Opens"
            ,"CONVERSIONVALUEINLOCALCURRENCY" AS "Conversion Value in Local Currency"
            ,"REACTIONS" AS "Reactions"
            ,"COSTINLOCALCURRENCY" AS "Cost in Local Currency"
        FROM bos_db.raw.fact_linkedin_performance
    )
    SELECT *
    FROM source