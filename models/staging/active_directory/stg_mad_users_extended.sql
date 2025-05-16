{{config(schema='STAGING',enabled=false)}}

WITH source AS (
    SELECT
        "DISPLAY_NAME_EXTENDED_USERS" AS "Display Name"
        ,"EMPLOYEE_TYPE_EXTENDED_USERS" AS "Employee Type"
        ,"EXTENDED_USERS_PRECOG_KEY" AS "Extended Users Precog Key"
        ,"ID_EXTENDED_USERS" AS "ID"
        ,"PRECOG_DELTA_KEY_EXTENDED_USERS" AS "Precog Delta Key"
        ,"USAGE_LOCATION_EXTENDED_USERS" AS "Usage Location"
        ,"USER_TYPE_EXTENDED_USERS" AS "User Type"
        ,"PRECOG_DELTA_VERSION_EXTENDED_USERS" AS "Precog Delta Version"
    FROM BOS_DB.BOS_MICROSOFT_ACTIVE_DIRECTORY_BOS_V2.EXTENDED_USERS
)

SELECT *
FROM source