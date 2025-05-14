{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        ID AS "ID"
        ,DESCRIPTION AS "Description"
        ,EXTERNALID AS "External ID"
        ,INVENTORYAVAILABLE AS "Inventory Available"
        ,ISINACTIVE AS "Is Inactive"
        ,NAME AS "Name"
        ,STATE AS "State"

        -- New Columns
        ,INVENTORYAVAILFORALLOC AS "Inventory Available For Allocation"

        /*
        "id" AS "ID"
        ,"description" AS "Description"
        ,"externalid" AS "External ID"
        ,"inventoryavailable" AS "Inventory Available"
        ,"isinactive" AS "Is Inactive"
        ,"name" AS "Name"
        ,"state" AS "State"
        */
    FROM BOS_DB.RAW.RIVERY_NS_INVENTORYSTATUS
)

SELECT *
FROM source