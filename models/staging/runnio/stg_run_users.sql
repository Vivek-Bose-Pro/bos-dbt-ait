{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "CREATED_AT_USERS" AS "Created At"
        ,"EMAIL_USERS" AS "Email"
        ,"FIRST_NAME_USERS" AS "First Name"
        ,"ID_USERS" AS "ID"
        ,"LAST_NAME_USERS" AS "Last Name"
        ,"PERMISSIONS_EDIT_OTHERS_USERS" AS "Permissions Edit Others"
        ,"PERMISSIONS_EDIT_PROJECTS_USERS" AS "Permissions Edit Projects"
        ,"PERMISSIONS_FINANCIAL_USERS" AS "Permissions Financial"
        --,"PERMISSIONS_MANAGE_OTHERS_USERS" AS "Permissions Manage Others"
        ,"PERMISSIONS_MANAGE_PROJECTS_USERS" AS "Permissions Manage Projects"
        ,"PERMISSIONS_TYPE_USERS" AS "Permissions Type"
        ,"PERSON_ID_USERS" AS "Person ID"
        ,"PRECOG_DELTA_KEY_USERS" AS "Precognition Delta Key"
        ,"UPDATED_AT_USERS" AS "Updated At"
        ,"USERS_PRECOG_KEY" AS "Users Precognition Key"
        ,"PRECOG_DELTA_VERSION_USERS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.USERS
)

SELECT *
FROM source