{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "CUSTOM_USERS_PRECOG_KEY" AS "Custom Users Precog Key"
        ,"DISPLAY_NAME_CUSTOM_USERS" AS "Display Name"
        ,"EMPLOYEE_TYPE_CUSTOM_USERS" AS "Employee Type"
        ,"ID_CUSTOM_USERS" AS "ID"
        ,"PRECOG_DELTA_KEY_CUSTOM_USERS" AS "Precog Delta Key"
        ,"USAGE_LOCATION_CUSTOM_USERS" AS "Usage Location"
        ,"USER_TYPE_CUSTOM_USERS" AS "User Type"
        ,"PRECOG_DELTA_VERSION_CUSTOM_USERS" AS "Precog Delta Version"
    FROM BOS_DB.BOS_MICROSOFT_ACTIVE_DIRECTORY_BOS_V2.CUSTOM_USERS
)

SELECT *
FROM source