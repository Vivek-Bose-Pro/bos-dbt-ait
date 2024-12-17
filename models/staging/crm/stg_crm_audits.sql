{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "Record Id" AS "Record ID"
        ,"Record_Id" AS "Record GUID"
        ,"Additional Info" AS "Additional Info"
        ,"Calling User_Id" AS "Calling User ID"
        ,"Calling User_LogicalName" AS "Calling User Logical Name"
        ,"Calling User_Name" AS "Calling User Name"
        ,"Change Data" AS "Change Data"
        ,"Changed By_Id" AS "Changed By ID"
        ,"Changed By_LogicalName" AS "Changed By Logical Name"
        ,"Changed By_Name" AS "Changed By Name"
        ,"Changed Date" AS "Changed Date"
        ,"Changed Field" AS "Changed Field"
        ,"Event" AS "Event"
        ,"Operation" AS "Operation"
        ,"Record_LogicalName" AS "Record Logical Name"
        ,"Record_Name" AS "Record Name"
        ,"Regarding_Id" AS "Regarding ID"
        ,"Regarding_LogicalName" AS "Regarding Logical Name"
        ,"Regarding_Name" AS "Regarding Name"
        ,"Time To Live In Seconds" AS "Time To Live In Seconds"
        ,"Transaction Id" AS "Transaction ID"
        ,"User Info" AS "User Info"
        ,"Version Number" AS "Version Number"
    FROM BOS_DB.CRM_RAW."crm_Audit"
)

SELECT *
FROM source