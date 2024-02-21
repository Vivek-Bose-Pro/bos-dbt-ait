{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "InternalId" AS "Department Internal ID"
        --,"Department Planning Category" AS "Department Planning Category"
        --,"Department Planning Category_InternalId" AS "Department Planning Category Internal ID"
        ,"Dept #" AS "Department Number"
        ,"ExternalId" AS "Departemnt External ID"
        ,"IncludeChildren" AS "Include Children"
        ,"IsInactive" AS "Is Inactive"
        ,"Name" AS "Department Name"
        --,"Parent_InternalId" AS "Parent Internal ID"
        --,"Parent_Name" AS "Parent Name"
    FROM BOS_DB.RAW."ns_Department"
)

SELECT *
FROM source