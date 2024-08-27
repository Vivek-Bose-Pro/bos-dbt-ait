{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        SELECT 
            "LIFECYCLESTATE" AS "Lifecycle State"
            ,"SPECIFICCONTENT_SHARECONTENT_SHARECOMMENTARY_INFERREDLOCALE" AS "Specific Content Share Commentary Inferred Locale"
            ,"SPECIFICCONTENT_SHARECONTENT_SHARECOMMENTARY_TEXT" AS "Specific Content Share Commentary Text"
            ,"SPECIFICCONTENT_SHARECONTENT_MEDIA" AS "Specific Content Share Media"
            ,"SPECIFICCONTENT_SHARECONTENT_SHAREMEDIACATEGORY" AS "Specific Content Share Media Category"
            ,"VISIBILITY_MEMBERNETWORKVISIBILITY" AS "Visibility Member Network Visibility"
            ,"CREATED_ACTOR" AS "Created Actor"
            ,"CREATED_TIME" AS "Created Time"
            ,"AUTHOR" AS "Author"
            ,"CLIENTAPPLICATION" AS "Client Application"
            ,"VERSIONTAG" AS "Version Tag"
            ,"ID" AS "ID"
            ,"FIRSTPUBLISHEDAT" AS "First Published At"
            ,"LASTMODIFIED_ACTOR" AS "Last Modified Actor"
            ,"LASTMODIFIED_TIME" AS "Last Modified Time"
            ,"DISTRIBUTION_DISTRIBUTEDVIAFOLLOWFEED" AS "Distribution Distributed Via Follow Feed"
            ,"DISTRIBUTION_FEEDDISTRIBUTION" AS "Distribution Feed Distribution"
            ,"CONTENTCERTIFICATIONRECORD" AS "Content Certification Record"
            ,"TIMESTAMP_CREATION" AS "Timestamp Creation"
            ,"SPECIFICCONTENT_SHARECONTENT_SHARECOMMENTARY_ATTRIBUTES" AS "Specific Content Share Commentary Attributes"
            ,"SPECIFICCONTENT_SHARECONTENT_SHAREFEATURES_HASHTAGS" AS "Specific Content Share Features Hashtags"
            ,"RESPONSECONTEXT_PARENT" AS "Response Context Parent"
            ,"RESPONSECONTEXT_ROOT" AS "Response Context Root"
        FROM bos_db.raw.linkedin_posts
    )
    SELECT *
    FROM source