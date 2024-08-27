{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        SELECT 
            "NAME" AS "Name"
            ,"DELETED" AS "Deleted"
            ,"CREATED_AT" AS "Created At"
            ,"UPDATED_AT" AS "Updated At"
            ,"BUSINESS_ID" AS "Business ID"
            ,"TIMEZONE_SWITCH_AT" AS "Timezone Switch At"
            ,"ID_UI" AS "ID UI"
            ,"TIMEZONE" AS "Timezone"
            ,"BUSINESS_NAME" AS "Business Name"
            ,"INDUSTRY_TYPE" AS "Industry Type"
            ,"ID" AS "ID"
            ,"APPROVAL_STATUS" AS "Approval Status"
        FROM bos_db.raw.twitter_entity_accounts
    )
    SELECT *
    FROM source