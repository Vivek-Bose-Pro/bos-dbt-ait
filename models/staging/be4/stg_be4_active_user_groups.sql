{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "ACTIVE_USERS_GROUPS_PRECOG_KEY" AS "Active Users Groups Precog Key"
        ,"ACTIVE_USERS_PRECOG_KEY" AS "Active Users Precog Key"
        ,"CURRENT_RISK_SCORE_ACTIVE_USERS_GROUPS" AS "Current Risk Score"
        ,"GROUP_TYPE_ACTIVE_USERS_GROUPS" AS "Group Type"
        ,"ID_ACTIVE_USERS_GROUPS" AS "ID"
        ,"MEMBER_COUNT_ACTIVE_USERS_GROUPS" AS "Member Count"
        ,"NAME_ACTIVE_USERS_GROUPS" AS "Name"
        ,"PRECOG_DELTA_KEY_ACTIVE_USERS_GROUPS" AS "Precog Delta Key"
        ,"PROVISIONING_GUID_ACTIVE_USERS_GROUPS" AS "Provisioning GUID"
        ,"STATUS_ACTIVE_USERS_GROUPS" AS "Status"
        ,"PRECOG_DELTA_VERSION_ACTIVE_USERS_GROUPS" AS "Precog Delta Version"
    FROM BOS_DB.BOS_KNOW_BE4_BOS.ACTIVE_USERS_GROUPS
)

SELECT *
FROM source