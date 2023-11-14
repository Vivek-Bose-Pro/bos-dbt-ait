{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "Id" AS "ID"
        ,"_Id" AS "_ID"
        ,"_LogicalName" AS "_Logical Name"
        --,"_Name" AS "_Name"
        ,"CreatedOn" AS "Created On"
        ,"Entity_Id" AS "Entity ID"
        ,"Entity_LogicalName" AS "Entity Logical Name"
        ,"Entity_Name" AS "Entity Name"
        ,"EntityType" AS "Entity Type"
        --,"Import Sequence Number" AS "Import Sequence Number"
        ,"ListMemberId" AS "List Member ID"
        ,"Marketing List_Id" AS "Marketing List ID"
        ,"Marketing List_LogicalName" AS "Marketing List Logical Name"
        ,"Marketing List_Name" AS "Marketing List Name"
        ,"ModifiedOn" AS "Modified On"
        --,"name" AS "Name"
        ,"Owner_Id" AS "Owner ID"
        ,"Owner_LogicalName" AS "Owner Logical Name"
        ,"Owner_Name" AS "Owner Name"
        ,"OwningBusinessUnit" AS "Owning Business Unit"
        ,"OwningUser" AS "Owning User"
        --,"Record Created On" AS "Record Created On"
        --,"Time Zone Rule Version Number" AS "Time Zone Rule Version Number"
        --,"UTC Conversion Time Zone Code" AS "UTC Conversion Time Zone Code"
        ,"VersionNumber" AS "Version Number"
    FROM BOS_DB.CRM_RAW."crm_ListMember"
)

SELECT *
FROM source