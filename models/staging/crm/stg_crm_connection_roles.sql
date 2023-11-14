{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "Connection Role" AS "Connection Role"
        ,"Component State" AS "Component State"
        ,"Connection Role Category" AS "Connection Role Category"
        ,"Created By (Delegate)_Id" AS "Created By Delegate ID"
        ,"Created By (Delegate)_LogicalName" AS "Created By Delegate Logical Name"
        ,"Created By (Delegate)_Name" AS "Created By Delegate Name"
        ,"Created By_Id" AS "Created By ID"
        ,"Created By_LogicalName" AS "Created By Logical Name"
        ,"Created By_Name" AS "Created By Name"
        ,"Created On" AS "Created On"
        ,"Customizable" AS "Customizable"
        ,"Description" AS "Description"
        --,"Import Sequence Number" AS "Import Sequence Number"
        ,"Introduced Version" AS "Introduced Version"
        ,"Modified By (Delegate)_Id" AS "Modified By Delegate ID"
        ,"Modified By (Delegate)_LogicalName" AS "Modified By Delegate Logical Name"
        ,"Modified By (Delegate)_Name" AS "Modified By Delegate Name"
        ,"Modified By_Id" AS "Modified By ID"
        ,"Modified By_LogicalName" AS "Modified By Logical Name"
        ,"Modified By_Name" AS "Modified By Name"
        ,"Modified On" AS "Modified On"
        ,"Name" AS "Name"
        ,"Organization_Id" AS "Organization ID"
        ,"Organization_LogicalName" AS "Organization Logical Name"
        ,"Organization_Name" AS "Organization Name"
        ,"Overwritten On" AS "Overwritten On"
        ,"Solution" AS "Solution"
        ,"State" AS "State"
        ,"Status" AS "Status"
        ,"Status Reason" AS "Status Reason"
        ,"Unique ID" AS "Unique ID"
        ,"Version Number" AS "Version Number"
    FROM BOS_DB.CRM_RAW."crm_ConnectionRole"
)

SELECT *
FROM source