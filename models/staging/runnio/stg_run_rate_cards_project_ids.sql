{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "PRECOG_DELTA_KEY_RATE_CARDS_PROJECT_IDS" AS "Precognition Delta Key"
        ,"PROJECT_IDS_RATE_CARDS_PROJECT_IDS" AS "Project IDs"
        ,"RATE_CARDS_PRECOG_KEY" AS "Rate Cards Precognition Key"
        ,"RATE_CARDS_PROJECT_IDS_PRECOG_KEY" AS "Rate Cards Project IDs Precognition Key"
        ,"PRECOG_DELTA_VERSION_RATE_CARDS_PROJECT_IDS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.RATE_CARDS_PROJECT_IDS
)

SELECT *
FROM source