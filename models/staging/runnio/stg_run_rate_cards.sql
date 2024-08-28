{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "BLENDED_RATE_RATE_CARDS" AS "Blended Rate"
        ,"CREATED_AT_RATE_CARDS" AS "Created At"
        ,"ID_RATE_CARDS" AS "ID"
        ,"IS_ARCHIVED_RATE_CARDS" AS "Is Archived"
        ,"IS_BLENDED_RATE_CARD_RATE_CARDS" AS "Is Blended Rate Card"
        ,"NAME_RATE_CARDS" AS "Name"
        ,"PRECOG_DELTA_KEY_RATE_CARDS" AS "Precognition Delta Key"
        ,"RATE_CARDS_PRECOG_KEY" AS "Rate Cards Precognition Key"
        ,"RATE_TYPE_RATE_CARDS" AS "Rate Type"
        ,"UPDATED_AT_RATE_CARDS" AS "Updated At"
        ,"PRECOG_DELTA_VERSION_RATE_CARDS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.RATE_CARDS
)

SELECT *
FROM source