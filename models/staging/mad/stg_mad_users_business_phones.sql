{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "BUSINESS_PHONES_USERS_BUSINESS_PHONES" AS "Business Phones"
        ,"PRECOG_DELTA_KEY_USERS_BUSINESS_PHONES" AS "Precog Delta Key"
        ,"USERS_BUSINESS_PHONES_PRECOG_KEY" AS "Users Business Phones Precog Key"
        ,"USERS_PRECOG_KEY" AS "Users Precog Key"
        ,"PRECOG_DELTA_VERSION_USERS_BUSINESS_PHONES" AS "Precog Delta Version"
    FROM BOS_DB.BOS_MICROSOFT_ACTIVE_DIRECTORY_BOS.USERS_BUSINESS_PHONES
)

SELECT *
FROM source