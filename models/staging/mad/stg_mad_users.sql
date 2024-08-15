{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "DISPLAY_NAME_USERS" AS "Display Name"
        ,"GIVEN_NAME_USERS" AS "Given Name"
        ,"ID_USERS" AS "ID"
        ,"JOB_TITLE_USERS" AS "Job Title"
        ,"MAIL_USERS" AS "Mail"
        ,"MOBILE_PHONE_USERS" AS "Mobile Phone"
        ,"OFFICE_LOCATION_USERS" AS "Office Location"
        ,"PRECOG_DELTA_KEY_USERS" AS "Precog Delta Key"
        ,"PREFERRED_LANGUAGE_USERS" AS "Preferred Language"
        ,"SURNAME_USERS" AS "Surname"
        ,"USER_PRINCIPAL_NAME_USERS" AS "User Principal Name"
        ,"USERS_PRECOG_KEY" AS "Users Precog Key"
        ,"PRECOG_DELTA_VERSION_USERS" AS "Precog Delta Version"
    FROM BOS_DB.BOS_MICROSOFT_ACTIVE_DIRECTORY_BOS.USERS
)

SELECT *
FROM source