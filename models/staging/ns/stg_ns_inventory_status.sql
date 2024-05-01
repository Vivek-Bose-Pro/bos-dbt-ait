{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "id" AS "ID"
        ,"description" AS "Description"
        ,"externalid" AS "External ID"
        ,"inventoryavailable" AS "Inventory Available"
        ,"isinactive" AS "Is Inactive"
        ,"name" AS "Name"
        ,"state" AS "State"
    FROM BOS_DB.RAW."nssql_inventorystatus"
)

SELECT *
FROM source