{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        SELECT 
            "SERVINGHOLDREASONS" AS "Serving Hold Reasons"
            ,"LASTMODIFIEDAT" AS "Last Modified At"
            ,"LASTMODIFIEDBY" AS "Last Modified By"
            ,"CONTENT_REFERENCE" AS "Content Reference"
            ,"CONTENT_TEXTAD_IMAGE" AS "Content Text Ad Image"
            ,"CONTENT_TEXTAD_DESCRIPTION" AS "Content Text Ad Description"
            ,"CONTENT_TEXTAD_HEADLINE" AS "Content Text Ad Headline"
            ,"CONTENT_TEXTAD_LANDINGPAGE" AS "Content Text Ad Landing Page"
            ,"CREATEDAT" AS "Created At"
            ,"ISTEST" AS "Is Test"
            ,"CREATEDBY" AS "Created By"
            ,"REVIEW_STATUS" AS "Review Status"
            ,"REVIEW_REJECTIONREASONS" AS "Review Rejection Reasons"
            ,"ISSERVING" AS "Is Serving"
            ,"CAMPAIGN" AS "Campaign"
            ,"ID" AS "ID"
            ,"INTENDEDSTATUS" AS "Intended Status"
            ,"ACCOUNT" AS "Account"
        FROM bos_db.raw.linkedin_ads_creatives
    )
    SELECT *
    FROM source