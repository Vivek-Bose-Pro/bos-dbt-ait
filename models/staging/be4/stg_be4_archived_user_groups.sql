{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "ARCHIVED_USERS_GROUPS_PRECOG_KEY" AS "Archived Users Groups Precog Key"
        ,"ARCHIVED_USERS_PRECOG_KEY" AS "Archived Users Precog Key"
        ,"CURRENT_RISK_SCORE_ARCHIVED_USERS_GROUPS" AS "Current Risk Score"
        ,"GROUP_TYPE_ARCHIVED_USERS_GROUPS" AS "Group Type"
        ,"ID_ARCHIVED_USERS_GROUPS" AS "ID"
        ,"MEMBER_COUNT_ARCHIVED_USERS_GROUPS" AS "Member Count"
        ,"NAME_ARCHIVED_USERS_GROUPS" AS "Name"
        ,"PRECOG_DELTA_KEY_ARCHIVED_USERS_GROUPS" AS "Precog Delta Key"
        ,"PROVISIONING_GUID_ARCHIVED_USERS_GROUPS" AS "Provisioning GUID"
        ,"STATUS_ARCHIVED_USERS_GROUPS" AS "Status"
        ,"PRECOG_DELTA_VERSION_ARCHIVED_USERS_GROUPS" AS "Precog Delta Version"
    FROM BOS_DB.BOS_KNOW_BE4_BOS.ARCHIVED_USERS_GROUPS
)

SELECT *
FROM source