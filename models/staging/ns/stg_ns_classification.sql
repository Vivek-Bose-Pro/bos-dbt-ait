{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "InternalId" AS "Classification Internal ID"
        --,"Class Planning Category" AS "Class Planning Category"
        --,"Class Planning Category_InternalId" AS "Class Planning Category Internal ID"
        ,"ExternalId" AS "Classification External ID"
        ,"IncludeChildren" AS "Include Children"
        ,"IsInactive" AS "Is Inactive"
        ,"Name" AS "Name"
        ,"NSPB Alias" AS "NSPB Alias"
        ,"Parent_InternalId" AS "Parent Internal ID"
        ,"Parent_Name" AS "Parent Name"
    FROM BOS_DB.RAW."ns_Classification"
)

SELECT *
FROM source