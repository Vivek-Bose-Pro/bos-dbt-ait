{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "EDIT_OTHERS_PERMISSION_INVITATIONS" AS "Edit Others Permission"
        ,"EDIT_PROJECTS_PERMISSION_INVITATIONS" AS "Edit Projects Permission"
        ,"EMAIL_INVITATIONS" AS "Email"
        ,"EXPIRES_AT_INVITATIONS" AS "Expires At"
        ,"FINANCIAL_PERMISSION_INVITATIONS" AS "Financial Permission"
        ,"ID_INVITATIONS" AS "ID"
        ,"INVITATIONS_PRECOG_KEY" AS "Invitations Precognition Key"
        ,"MANAGE_OTHERS_PERMISSION_INVITATIONS" AS "Manage Others Permission"
        ,"MANAGE_PROJECTS_PERMISSION_INVITATIONS" AS "Manage Projects Permission"
        ,"PRECOG_DELTA_KEY_INVITATIONS" AS "Precognition Delta Key"
        ,"SENT_AT_INVITATIONS" AS "Sent At"
        ,"USER_TYPE_INVITATIONS" AS "User Type"
        ,"PRECOG_DELTA_VERSION_INVITATIONS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.INVITATIONS
)

SELECT *
FROM source