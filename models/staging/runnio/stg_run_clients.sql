{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "CLIENTS_PRECOG_KEY" AS "Clients Precognition Key"
        ,"CREATED_AT_CLIENTS" AS "Created At"
        ,"ID_CLIENTS" AS "ID"
        ,"IS_ARCHIVED_CLIENTS" AS "Is Archived"
        ,"NAME_CLIENTS" AS "Name"
        ,"PRECOG_DELTA_KEY_CLIENTS" AS "Precognition Delta Key"
        ,"UPDATED_AT_CLIENTS" AS "Updated At"
        ,"WEBSITE_CLIENTS" AS "Website"
        ,"PRECOG_DELTA_VERSION_CLIENTS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.CLIENTS
)

SELECT *
FROM source