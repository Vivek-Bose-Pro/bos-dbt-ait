{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        SELECT 
            "DATE" AS "Date"
            ,"EMAIL_CONTACTS_DAY" AS "Email Contacts Per Day"
            ,"END_TIME" AS "End Time"
            ,"FOLLOWER_COUNT_DAY" AS "Follower Count Per Day"
            ,"FOLLOWERS_COUNT" AS "Followers Count"
            ,"FOLLOWS_COUNT" AS "Follows Count"
            ,"GET_DIRECTIONS_CLICKS_DAY" AS "Get Directions Clicks Per Day"
            ,"ID" AS "ID"
            ,"IG_ID" AS "Instagram ID"
            ,"IMPRESSIONS_DAY" AS "Impressions Per Day"
            ,"MEDIA_COUNT" AS "Media Count"
            ,"NAME" AS "Name"
            ,"PHONE_CALL_CLICKS_DAY" AS "Phone Call Clicks Per Day"
            ,"PROFILE_VIEWS_DAY" AS "Profile Views Per Day"
            ,"REACH_DAY" AS "Reach Per Day"
            ,"TEXT_MESSAGE_CLICKS_DAY" AS "Text Message Clicks Per Day"
            ,"USERNAME" AS "Username"
            ,"WEBSITE_CLICKS_DAY" AS "Website Clicks Per Day"
            ,"_RIVERY_RIVER_ID" AS "Rivery River ID"
            ,"_RIVERY_RUN_ID" AS "Rivery Run ID"
            ,"_RIVERY_LAST_UPDATE" AS "Rivery Last Update"
        FROM bos_db.raw.instagram_social_insights_account_daily
    )
    SELECT *
    FROM source