{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "InternalId" AS "Classification Subsidiary List Internal ID"
        ,"ListId" AS "Classification Subsidiary List ID"
        --,"Class Planning Category" AS "Class Planning Category"
        --,"Class Planning Category_InternalId" AS "Class Planning Category Internal ID"
        ,"ExternalId" AS "Classification Subsidiary List External ID"
        ,"IncludeChildren" AS "Include Children"
        ,"IsInactive" AS "Is Inactive"
        ,"Name" AS "Name"
        ,"NSPB Alias" AS "NSPB Alias"
        ,"Parent_InternalId" AS "Parent Internal ID"
        ,"Parent_Name" AS "Parent Name"
        ,"SubsidiaryList_InternalId" AS "Subsidiary List Internal ID"
        --,"SubsidiaryList_Name" AS "Subsidiary List Name"
    FROM BOS_DB.RAW."ns_Classification_subsidiaryList"
)

SELECT *
FROM source