{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        SELECT 
            "USERNAME" AS "Username"
            ,"WEBSITE" AS "Website"
            ,"IMPRESSIONS_DAY" AS "Impressions Per Day"
            ,"MEDIA_COUNT" AS "Media Count"
            ,"NAME" AS "Name"
            ,"PROFILE_VIEWS_DAY" AS "Profile Views Per Day"
            ,"FOLLOWERS_COUNT" AS "Followers Count"
            ,"FOLLOWER_COUNT_DAY" AS "Follower Count Per Day"
            ,"PROFILE_PICTURE_URL" AS "Profile Picture URL"
            ,"DATE" AS "Date"
            ,"IG_ID" AS "Instagram ID"
            ,"FOLLOWS_COUNT" AS "Follows Count"
            ,"REACH_DAY" AS "Reach Per Day"
            ,"ID" AS "ID"
            ,"BIOGRAPHY" AS "Biography"
            ,"END_TIME" AS "End Time"
        FROM bos_db.raw.ig_accounts
    )
    SELECT *
    FROM source