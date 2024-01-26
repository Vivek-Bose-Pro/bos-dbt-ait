{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        SELECT 
            "ENGAGEMENT_LIFETIME" AS "Engagement Lifetime"
            ,"DATE" AS "Date"
            ,"END_TIME" AS "End Time"
            ,"MEDIA_TYPE" AS "Media Type"
            ,"IG_ID" AS "Instagram ID"
            ,"OWNER_ID" AS "Owner ID"
            ,"COMMENTS_COUNT" AS "Comments Count"
            ,"LIKE_COUNT" AS "Like Count"
            ,"PERMALINK" AS "Permalink"
            ,"USERNAME" AS "Username"
            ,"CAPTION" AS "Caption"
            ,"TIMESTAMP" AS "Timestamp"
            ,"ACC_ID" AS "Account ID"
            ,"MEDIA_ID" AS "Media ID"
            ,"IMPRESSIONS_LIFETIME" AS "Impressions Lifetime"
            ,"REACH_LIFETIME" AS "Reach Lifetime"
            ,"SAVED_LIFETIME" AS "Saved Lifetime"
            ,"VIDEO_VIEWS_LIFETIME" AS "Video Views Lifetime"
            ,"CAROUSEL_ALBUM_ENGAGEMENT_LIFETIME" AS "Carousel Album Engagement Lifetime"
            ,"CAROUSEL_ALBUM_IMPRESSIONS_LIFETIME" AS "Carousel Album Impressions Lifetime"
            ,"CAROUSEL_ALBUM_REACH_LIFETIME" AS "Carousel Album Reach Lifetime"
            ,"EXITS_LIFETIME" AS "Exits Lifetime"
            ,"IS_STORY" AS "Is Story"
            ,"REPLIES_LIFETIME" AS "Replies Lifetime"
            ,"TAPS_FORWARD_LIFETIME" AS "Taps Forward Lifetime"
            ,"TAPS_BACK_LIFETIME" AS "Taps Back Lifetime"
            ,"_RIVERY_RIVER_ID" AS "Rivery River ID"
            ,"_RIVERY_RUN_ID" AS "Rivery Run ID"
            ,"_RIVERY_LAST_UPDATE" AS "Rivery Last Update"
        FROM bos_db.raw.instagram_social_insights_media_all_medias
    )
    SELECT *
    FROM source