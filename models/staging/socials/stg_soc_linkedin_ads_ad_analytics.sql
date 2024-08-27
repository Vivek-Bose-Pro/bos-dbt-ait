{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        SELECT 
            "START_DATE" AS "Start Date"
            ,"END_DATE" AS "End Date"
            ,"PIVOTVALUE" AS "Pivot Value"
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
            ,"PIVOT" AS "Pivot"
            ,"VIDEOTHIRDQUARTILECOMPLETIONS" AS "Video Third Quartile Completions"
            ,"CLICKS" AS "Clicks"
            ,"TOTALENGAGEMENTS" AS "Total Engagements"
            ,"PIVOTVALUES" AS "Pivot Values"
            ,"VIDEOVIEWS" AS "Video Views"
            ,"LIKES" AS "Likes"
            ,"OPENS" AS "Opens"
            ,"CONVERSIONVALUEINLOCALCURRENCY" AS "Conversion Value in Local Currency"
            ,"REACTIONS" AS "Reactions"
            ,"COSTINLOCALCURRENCY" AS "Cost in Local Currency"
        FROM bos_db.raw.linkedin_ads_ad_analytics
    )
    SELECT *
    FROM source