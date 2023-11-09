{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "TeamRoleId" AS "Team Role ID"
        ,"RoleId" AS "Role ID"
        ,"TeamId" AS "Team ID"
        ,"VersionNumber" AS "Version Number"
    FROM BOS_DB.CRM_RAW."crm_TeamRoles"
)

SELECT *
FROM source