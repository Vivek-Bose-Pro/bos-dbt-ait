{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "Post" AS "Post"
        ,"Created By (Delegate)_Id" AS "Created By Delegate ID"
        ,"Created By (Delegate)_LogicalName" AS "Created By Delegate Logical Name"
        ,"Created By (Delegate)_Name" AS "Created By Delegate Name"
        ,"Created By_Id" AS "Created By ID"
        ,"Created By_LogicalName" AS "Created By Logical Name"
        ,"Created By_Name" AS "Created By Name"
        ,"Created On" AS "Created On"
        ,"Modified By (Delegate)_Id" AS "Modified By Delegate ID"
        ,"Modified By (Delegate)_LogicalName" AS "Modified By Delegate Logical Name"
        ,"Modified By (Delegate)_Name" AS "Modified By Delegate Name"
        ,"Modified By_Id" AS "Modified By ID"
        ,"Modified By_LogicalName" AS "Modified By Logical Name"
        ,"Modified By_Name" AS "Modified By Name"
        ,"Modified On" AS "Modified On"
        ,"Organization_Id" AS "Organization ID"
        ,"Organization_LogicalName" AS "Organization Logical Name"
        ,"Organization_Name" AS "Organization Name"
        ,"Owner_Id" AS "Owner ID"
        ,"Owner_LogicalName" AS "Owner Logical Name"
        ,"Owner_Name" AS "Owner Name"
        ,"Regarding object owning Business Unit_Id" AS "Regarding Object Owning Business Unit ID"
        ,"Regarding object owning Business Unit_LogicalName" AS "Regarding Object Owning Business Unit Logical Name"
        --,"Regarding object owning Business Unit_Name" AS "Regarding Object Owning Business Unit Name"
        ,"Regarding_Id" AS "Regarding ID"
        ,"Regarding_LogicalName" AS "Regarding Logical Name"
        ,"Regarding_Name" AS "Regarding Name"
        ,"Source" AS "Source"
        ,"Text" AS "Text"
        --,"Time Zone Rule Version Number" AS "Time Zone Rule Version Number"
        ,"Type" AS "Type"
        --,"UTC Conversion Time Zone Code" AS "UTC Conversion Time Zone Code"
    FROM BOS_DB.CRM_RAW."crm_Post"
)

SELECT *
FROM source