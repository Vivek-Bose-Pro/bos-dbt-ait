{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        SELECT 
            "DATE" AS "Date"
            ,"CHANNEL_ID" AS "Channel ID"
            ,"VIDEO_ID" AS "Video ID"
            ,"LIVE_OR_ON_DEMAND" AS "Live or On Demand"
            ,"SUBSCRIBED_STATUS" AS "Subscribed Status"
            ,"COUNTRY_CODE" AS "Country Code"
            ,"VIEWS" AS "Views"
            ,"COMMENTS" AS "Comments"
            ,"LIKES" AS "Likes"
            ,"DISLIKES" AS "Dislikes"
            ,"SHARES" AS "Shares"
            ,"WATCH_TIME_MINUTES" AS "Watch Time (Minutes)"
            ,"AVERAGE_VIEW_DURATION_SECONDS" AS "Average View Duration (Seconds)"
            ,"AVERAGE_VIEW_DURATION_PERCENTAGE" AS "Average View Duration Percentage"
            ,"ANNOTATION_IMPRESSIONS" AS "Annotation Impressions"
            ,"ANNOTATION_CLICKABLE_IMPRESSIONS" AS "Annotation Clickable Impressions"
            ,"ANNOTATION_CLICKS" AS "Annotation Clicks"
            ,"ANNOTATION_CLICK_THROUGH_RATE" AS "Annotation Click Through Rate"
            ,"ANNOTATION_CLOSABLE_IMPRESSIONS" AS "Annotation Closable Impressions"
            ,"ANNOTATION_CLOSES" AS "Annotation Closes"
            ,"ANNOTATION_CLOSE_RATE" AS "Annotation Close Rate"
            ,"CARD_TEASER_IMPRESSIONS" AS "Card Teaser Impressions"
            ,"CARD_TEASER_CLICKS" AS "Card Teaser Clicks"
            ,"CARD_TEASER_CLICK_RATE" AS "Card Teaser Click Rate"
            ,"CARD_IMPRESSIONS" AS "Card Impressions"
            ,"CARD_CLICKS" AS "Card Clicks"
            ,"CARD_CLICK_RATE" AS "Card Click Rate"
            ,"SUBSCRIBERS_GAINED" AS "Subscribers Gained"
            ,"SUBSCRIBERS_LOST" AS "Subscribers Lost"
            ,"VIDEOS_ADDED_TO_PLAYLISTS" AS "Videos Added to Playlists"
            ,"VIDEOS_REMOVED_FROM_PLAYLISTS" AS "Videos Removed from Playlists"
            ,"RED_VIEWS" AS "Red Views"
            ,"RED_WATCH_TIME_MINUTES" AS "Red Watch Time (Minutes)"
        FROM bos_db.raw.youtube_user_analytics
    )
    SELECT *
    FROM source