{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "STYLE" AS "Style"
        ,"PROJECTKEYS" AS "Project Keys"
        ,"DESCRIPTION" AS "Description"
        ,"LEAD_DISPLAYNAME" AS "Lead Display Name"
        ,"LEAD_SELF" AS "Lead Self"
        ,"LEAD_AVATARURLS__16X16" AS "Lead Avatar URL 16x16"
        ,"LEAD_AVATARURLS__48X48" AS "Lead Avatar URL 48x48"
        ,"LEAD_AVATARURLS__24X24" AS "Lead Avatar URL 24x24"
        ,"LEAD_AVATARURLS__32X32" AS "Lead Avatar URL 32x32"
        ,"LEAD_ACCOUNTTYPE" AS "Lead Account Type"
        ,"LEAD_ACTIVE" AS "Lead Active"
        ,"LEAD_ACCOUNTID" AS "Lead Account ID"
        ,"URL" AS "URL"
        ,"NAME" AS "Name"
        ,"ISSUETYPES" AS "Issue Types"
        ,"SELF" AS "Self"
        ,"PROJECTTYPEKEY" AS "Project Type Key"
        ,"AVATARURLS__16X16" AS "Avatar URL 16x16"
        ,"AVATARURLS__48X48" AS "Avatar URL 48x48"
        ,"AVATARURLS__24X24" AS "Avatar URL 24x24"
        ,"AVATARURLS__32X32" AS "Avatar URL 32x32"
        ,"SIMPLIFIED" AS "Simplified"
        ,"KEY" AS "Key"
        ,"ISPRIVATE" AS "Is Private"
        ,"PROJECTCATEGORY_SELF" AS "Project Category Self"
        ,"PROJECTCATEGORY_ID" AS "Project Category ID"
        ,"PROJECTCATEGORY_NAME" AS "Project Category Name"
        ,"PROJECTCATEGORY_DESCRIPTION" AS "Project Category Description"
        ,"ENTITYID" AS "Entity ID"
        ,"ID" AS "ID"
        ,"EXPAND" AS "Expand"
        ,"UUID" AS "UUID"
        ,"_RIVERY_RIVER_ID" AS "Rivery River ID"
        ,"_RIVERY_RUN_ID" AS "Rivery Run ID"
        ,"_RIVERY_LAST_UPDATE" AS "Rivery Last Update"
    FROM BOS_DB.RAW.RIVERY_JIRA_JIRA_PROJECT
)

SELECT *
FROM source