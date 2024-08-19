{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "CREATED_DATE_TIME_GROUPS" AS "Created Date Time"
        ,"DESCRIPTION_GROUPS" AS "Description"
        ,"DISPLAY_NAME_GROUPS" AS "Display Name"
        ,"GROUPS_PRECOG_KEY" AS "Groups Precog Key"
        ,"ID_GROUPS" AS "ID"
        ,"IS_ASSIGNABLE_TO_ROLE_GROUPS" AS "Is Assignable To Role"
        ,"MAIL_ENABLED_GROUPS" AS "Mail Enabled"
        ,"MAIL_GROUPS" AS "Mail"
        ,"MAIL_NICKNAME_GROUPS" AS "Mail Nickname"
        ,"MEMBERSHIP_RULE_GROUPS" AS "Membership Rule"
        ,"MEMBERSHIP_RULE_PROCESSING_STATE_GROUPS" AS "Membership Rule Processing State"
        ,"PRECOG_DELTA_KEY_GROUPS" AS "Precog Delta Key"
        ,"RENEWED_DATE_TIME_GROUPS" AS "Renewed Date Time"
        ,"SECURITY_ENABLED_GROUPS" AS "Security Enabled"
        ,"SECURITY_IDENTIFIER_GROUPS" AS "Security Identifier"
        ,"VISIBILITY_GROUPS" AS "Visibility"
        ,"PRECOG_DELTA_VERSION_GROUPS" AS "Precog Delta Version"
    FROM BOS_DB.BOS_MICROSOFT_ACTIVE_DIRECTORY_BOS.GROUPS
)

SELECT *
FROM source