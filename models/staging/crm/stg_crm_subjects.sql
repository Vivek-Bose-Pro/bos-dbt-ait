{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "Subject" AS "Subject"
        --,"Created By (Delegate)_Id" AS "Created By Delegate ID"
        --,"Created By (Delegate)_LogicalName" AS "Created By Delegate Logical Name"
        --,"Created By (Delegate)_Name" AS "Created By Delegate Name"
        --,"Created By (External Party)_Id" AS "Created By External Party ID"
        --,"Created By (External Party)_LogicalName" AS "Created By External Party Logical Name"
        --,"Created By (External Party)_Name" AS "Created By External Party Name"
        ,"Created By_Id" AS "Created By ID"
        ,"Created By_LogicalName" AS "Created By Logical Name"
        ,"Created By_Name" AS "Created By Name"
        ,"Created On" AS "Created On"
        ,"Description" AS "Description"
        ,"Feature Mask" AS "Feature Mask"
        --,"Import Sequence Number" AS "Import Sequence Number"
        --,"Modified By (Delegate)_Id" AS "Modified By Delegate ID"
        --,"Modified By (Delegate)_LogicalName" AS "Modified By Delegate Logical Name"
        --,"Modified By (Delegate)_Name" AS "Modified By Delegate Name"
        --,"Modified By (External Party)_Id" AS "Modified By External Party ID"
        --,"Modified By (External Party)_LogicalName" AS "Modified By External Party Logical Name"
        --,"Modified By (External Party)_Name" AS "Modified By External Party Name"
        ,"Modified By_Id" AS "Modified By ID"
        ,"Modified By_LogicalName" AS "Modified By Logical Name"
        ,"Modified By_Name" AS "Modified By Name"
        ,"Modified On" AS "Modified On"
        ,"Organization_Id" AS "Organization ID"
        ,"Organization_LogicalName" AS "Organization Logical Name"
        ,"Organization_Name" AS "Organization Name"
        --,"Parent Subject_Id" AS "Parent Subject ID"
        --,"Parent Subject_LogicalName" AS "Parent Subject Logical Name"
        --,"Parent Subject_Name" AS "Parent Subject Name"
        --,"Record Created On" AS "Record Created On"
        ,"Title" AS "Title"
        ,"Version Number" AS "Version Number"
    FROM BOS_DB.CRM_RAW."crm_Subject"
)

SELECT *
FROM source