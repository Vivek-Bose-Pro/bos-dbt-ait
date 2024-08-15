{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "GROUPS_PRECOG_KEY" AS "Groups Precog Key"
        ,"GROUPS_PROXY_ADDRESSES_PRECOG_KEY" AS "Groups Proxy Addresses Precog Key"
        ,"PRECOG_DELTA_KEY_GROUPS_PROXY_ADDRESSES" AS "Precog Delta Key"
        ,"PROXY_ADDRESSES_GROUPS_PROXY_ADDRESSES" AS "Proxy Addresses"
        ,"PRECOG_DELTA_VERSION_GROUPS_PROXY_ADDRESSES" AS "Precog Delta Version"
    FROM BOS_DB.BOS_MICROSOFT_ACTIVE_DIRECTORY_BOS.GROUPS_PROXY_ADDRESSES
)

SELECT *
FROM source