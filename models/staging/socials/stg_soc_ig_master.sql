{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        SELECT 
            "CHANNEL" AS "Channel"
            ,"OWNER_ID" AS "Owner ID"
            ,"ACCOUNT_ID" AS "Account ID"
            ,"ACCOUNT_NAME" AS "Account Name"
            ,"IG_ID" AS "Instagram ID"
            ,"POST_ID" AS "Post ID"
            ,"MEDIA_URL" AS "Media URL"
            ,"PERMALINK" AS "Permalink"
            ,"MEDIA_TYPE" AS "Media Type"
            ,"CREATED_DATE" AS "Created Date"
            ,"DATE" AS "Date"
            ,"TITLE_CAPTION" AS "Title Caption"
            ,"VIDEO_VIEWS" AS "Video Views"
            ,"LIKES" AS "Likes"
            ,"COMMENTS" AS "Comments"
            ,"REACH" AS "Reach"
            ,"IMPRESSIONS" AS "Impressions"
            ,"ENGAGEMENT" AS "Engagement"
            ,"SAVED" AS "Saved"
            ,"TOTAL_FOLLOWERS" AS "Total Followers"
            ,"FOLLOWS" AS "Follows"
            ,"PAGE_IMPRESSIONS" AS "Page Impressions"
            ,"PAGE_REACH" AS "Page Reach"
        FROM bos_db.raw.ig_master
    )
    SELECT *
    FROM source