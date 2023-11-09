{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "TeamMembershipId" AS "Team Membership ID"
        ,"SystemUserId" AS "System User ID"
        ,"TeamId" AS "Team ID"
        ,"VersionNumber" AS "Version Number"
    FROM BOS_DB.CRM_RAW."crm_TeamMembership"
)

SELECT *
FROM source