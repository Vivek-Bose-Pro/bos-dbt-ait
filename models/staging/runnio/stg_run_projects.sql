{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "BUDGET_PROJECTS" AS "Budget"
        ,"CLIENT_ID_PROJECTS" AS "Client ID"
        ,"CREATED_AT_PROJECTS" AS "Created At"
        ,"ID_PROJECTS" AS "ID"
        ,"IS_ARCHIVED_PROJECTS" AS "Is Archived"
        ,"IS_CONFIRMED_PROJECTS" AS "Is Confirmed"
        ,"IS_TEMPLATE_PROJECTS" AS "Is Template"
        ,"NAME_PROJECTS" AS "Name"
        ,"PRECOG_DELTA_KEY_PROJECTS" AS "Precognition Delta Key"
        ,"PRICING_MODEL_PROJECTS" AS "Pricing Model"
        ,"PROJECTS_PRECOG_KEY" AS "Projects Precognition Key"
        ,"RATE_CARD_ID_PROJECTS" AS "Rate Card ID"
        ,"RATE_TYPE_PROJECTS" AS "Rate Type"
        ,"UPDATED_AT_PROJECTS" AS "Updated At"
        ,"PRECOG_DELTA_VERSION_PROJECTS" AS "Precognition Delta Version"
    FROM BOS_DB.BOS_RUNN_BOS.PROJECTS
)

SELECT *
FROM source