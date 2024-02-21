{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "InternalId" AS "Product Lists Internal ID"
        ,"Created" AS "Created"
        --,"CustomForm_InternalId" AS "Custom Form Internal ID"
        --,"CustomForm_Name" AS "Custom Form Name"
        ,"Description" AS "Description"
        ,"Entity Owner" AS "Entity Owner"
        ,"Entity Owner_InternalId" AS "Entity Owner Internal ID"
        --,"ExternalId" AS "Product Lists External ID"
        --,"Id" AS "Product Lists ID"
        ,"IsInactive" AS "Is Inactive"
        ,"LastModified" AS "Last Modified"
        ,"Name" AS "Name"
        ,"Owner_InternalId" AS "Owner Internal ID"
        ,"Owner_Name" AS "Owner Name"
        ,"Scope" AS "Scope"
        ,"Scope_InternalId" AS "Scope Internal ID"
        ,"Template ID" AS "Template ID"
        ,"Type" AS "Type"
        ,"Type_InternalId" AS "Type Internal ID"
    FROM BOS_DB.RAW."ns_Product Lists"
)

SELECT *
FROM source