{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "PERSON_IDS_ROLES_PERSON_IDS" AS "Person IDs"
        ,"PRECOG_DELTA_KEY_ROLES_PERSON_IDS" AS "Precognition Delta Key"
        ,"ROLES_PERSON_IDS_PRECOG_KEY" AS "Roles Person IDs Precognition Key"
        ,"ROLES_PRECOG_KEY" AS "Roles Precognition Key"
        ,"PRECOG_DELTA_VERSION_ROLES_PERSON_IDS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.ROLES_PERSON_IDS
)

SELECT *
FROM source