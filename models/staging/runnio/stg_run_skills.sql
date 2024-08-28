{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "CREATED_AT_SKILLS" AS "Created At"
        ,"ID_SKILLS" AS "ID"
        ,"NAME_SKILLS" AS "Name"
        ,"PRECOG_DELTA_KEY_SKILLS" AS "Precognition Delta Key"
        ,"SKILLS_PRECOG_KEY" AS "Skills Precognition Key"
        ,"UPDATED_AT_SKILLS" AS "Updated At"
        ,"PRECOG_DELTA_VERSION_SKILLS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.SKILLS
)

SELECT *
FROM source