{{ config(schema="STAGING", enabled=true) }}

WITH source AS (
    SELECT 
        "UNTRANSLATEDNAME" AS "Untranslated Name"
        ,"CLAUSENAMES" AS "Clause Names"
        ,"SEARCHABLE" AS "Searchable"
        ,"NAVIGABLE" AS "Navigable"
        ,"CUSTOM" AS "Custom"
        ,"KEY" AS "Key"
        ,"ORDERABLE" AS "Orderable"
        ,"SCOPE_PROJECT_ID" AS "Scope Project ID"
        ,"SCOPE_TYPE" AS "Scope Type"
        ,"SCHEMA_ITEMS" AS "Schema Items"
        ,"SCHEMA_SYSTEM" AS "Schema System"
        ,"SCHEMA_CUSTOM" AS "Schema Custom"
        ,"SCHEMA_CUSTOMID" AS "Schema Custom ID"
        ,"SCHEMA_CONFIGURATION_ISMULTI" AS "Schema Configuration Is Multi"
        ,"SCHEMA_TYPE" AS "Schema Type"
        ,"ID" AS "ID"
        ,"NAME" AS "Name"
        ,"_RIVERY_RIVER_ID" AS "Rivery River ID"
        ,"_RIVERY_RUN_ID" AS "Rivery Run ID"
        ,"_RIVERY_LAST_UPDATE" AS "Rivery Last Update"
    FROM BOS_DB.RAW.RIVERY_JIRA_JIRA_ISSUE_FIELDS
)

SELECT *
FROM source