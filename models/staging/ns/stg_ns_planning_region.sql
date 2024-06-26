{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "InternalId" AS "Internal ID"
        ,"CustomForm_InternalId" AS "Custom Form Internal ID"
        ,"CustomForm_Name" AS "Custom Form Name"
        ,"ExternalId" AS "External ID"
        ,"IsInactive" AS "Is Inactive"
        ,"Name" AS "Name"
        ,"Owner_InternalId" AS "Owner Internal ID"
        ,"Owner_Name" AS "Owner Name"
        ,"Parent L1" AS "Parent Level 1"
        ,"Parent L1_InternalId" AS "Parent Level 1 Internal ID"
        ,"Parent L2" AS "Parent Level 2"
        ,"Parent L2_InternalId" AS "Parent Level 2 Internal ID"
        ,"Parent_InternalId" AS "Parent Internal ID"
        ,"Parent_Name" AS "Parent Name"
    FROM BOS_DB.RAW."ns_PlanningRegion"
)

SELECT *
FROM source