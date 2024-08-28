{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "CREATED_AT_ROLES" AS "Created At"
        ,"DEFAULT_HOUR_COST_ROLES" AS "Default Hour Cost"
        ,"ID_ROLES" AS "ID"
        ,"IS_ARCHIVED_ROLES" AS "Is Archived"
        ,"NAME_ROLES" AS "Name"
        ,"PRECOG_DELTA_KEY_ROLES" AS "Precognition Delta Key"
        ,"ROLES_PRECOG_KEY" AS "Roles Precognition Key"
        ,"STANDARD_RATE_ROLES" AS "Standard Rate"
        ,"UPDATED_AT_ROLES" AS "Updated At"
        ,"PRECOG_DELTA_VERSION_ROLES" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.ROLES
)

SELECT *
FROM source