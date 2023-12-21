{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        SELECT 
            "NEW_LIKE_COUNT" AS "New Like Count"
            ,"PAGE_FAN_REMOVES_DAY" AS "Page Fan Removes Day"
            ,"ID" AS "ID"
            ,"CATEGORY" AS "Category"
            ,"PAGE_FAN_ADDS_DAY" AS "Page Fan Adds Day"
            ,"FAN_COUNT" AS "Fan Count"
            ,"ENGAGEMENT_COUNT" AS "Engagement Count"
            ,"ENGAGEMENT_SOCIAL_SENTENCE" AS "Engagement Social Sentence"
            ,"PAGE_ENGAGED_USERS_DAY" AS "Page Engaged Users Day"
            ,"PAGE_IMPRESSIONS_DAY" AS "Page Impressions Day"
            ,"WEBSITE" AS "Website"
            ,"VERIFICATION_STATUS" AS "Verification Status"
            ,"PAGE_VIEWS_TOTAL_DAY" AS "Page Views Total Day"
            ,"PAGE_POST_ENGAGEMENTS_DAY" AS "Page Post Engagements Day"
            ,"PAGE_POSTS_IMPRESSIONS_UNIQUE_DAY" AS "Page Posts Impressions Unique Day"
            ,"DATE" AS "Date"
            ,"PAGE_WEBSITE_CLICKS_LOGGED_IN_UNIQUE_DAY" AS "Page Website Clicks Logged In Unique Day"
            ,"PAGE_CONSUMPTIONS_DAY" AS "Page Consumptions Day"
            ,"NAME" AS "Name"
            ,"PAGE_CONSUMPTIONS_UNIQUE_DAY" AS "Page Consumptions Unique Day"
            ,"PLACE_TYPE" AS "Place Type"
            ,"PAGE_IMPRESSIONS_UNIQUE_DAY" AS "Page Impressions Unique Day"
            ,"END_TIME" AS "End Time"
            ,"PAGE_POSTS_IMPRESSIONS_DAY" AS "Page Posts Impressions Day"
            ,"PAGE_FANS_DAY" AS "Page Fans Day"
        FROM bos_db.raw.fb_pages
    )
    SELECT *
    FROM source