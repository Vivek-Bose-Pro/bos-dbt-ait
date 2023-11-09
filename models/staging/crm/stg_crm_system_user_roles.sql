{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "SystemUserRoleId" AS "System User Role ID"
        ,"RoleId" AS "Role ID"
        ,"SystemUserId" AS "System User ID"
        ,"VersionNumber" AS "Version Number"
    FROM BOS_DB.CRM_RAW."crm_SystemUserRoles"
)

SELECT *
FROM source