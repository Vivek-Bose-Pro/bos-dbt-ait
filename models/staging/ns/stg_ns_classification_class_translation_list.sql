{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "InternalId" AS "Classification Class Translation List Internal ID"
        ,"ListId" AS "Classification Classs Translation List ID"
        --,"Class Planning Category" AS "Class Planning Category"
        --,"Class Planning Category_InternalId" AS "Class Planning Category Internal ID"
        ,"ClassTranslationList_Language" AS "Class Translation List Language"
        --,"ClassTranslationList_Locale" AS "Class Translation List Locale"
        --,"ClassTranslationList_Name" AS "Class Translation List Name"
        --,"ClassTranslationList_ReplaceAll" AS "Class Translation List Replace All"
        ,"ExternalId" AS "Classification Class Translation External ID"
        ,"IncludeChildren" AS "Include Children"
        ,"IsInactive" AS "Is Inactive"
        ,"Name" AS "Name"
        ,"NSPB Alias" AS "NSPB Alias"
        ,"Parent_InternalId" AS "Parent Internal ID"
        ,"Parent_Name" AS "Parent Name"
    FROM BOS_DB.RAW."ns_Classification_classTranslationList"
)

SELECT *
FROM source