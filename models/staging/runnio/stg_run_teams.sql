{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "CREATED_AT_TEAMS" AS "Created At"
        ,"ID_TEAMS" AS "ID"
        ,"NAME_TEAMS" AS "Name"
        ,"PRECOG_DELTA_KEY_TEAMS" AS "Precognition Delta Key"
        ,"TEAMS_PRECOG_KEY" AS "Teams Precognition Key"
        ,"UPDATED_AT_TEAMS" AS "Updated At"
        ,"PRECOG_DELTA_VERSION_TEAMS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.TEAMS
)

SELECT *
FROM source