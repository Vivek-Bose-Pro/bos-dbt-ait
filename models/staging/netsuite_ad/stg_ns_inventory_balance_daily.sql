{{config(schema='STAGING',enabled=true,materialized='incremental',tags=["once_daily"])}}

WITH source AS (
    SELECT
        "item id" AS "Item ID"
        ,"location id" AS "Location ID"
        ,"inventory status id" AS "Inventory Status ID"
        ,"inventory status" AS "Inventory Status"
        ,"quantity on hand" AS "Quantity On Hand"
        ,"quantity picked" AS "Quantity Picked"
        ,"quantity committed" AS "Quantity Committed"
        ,"quantity available" AS "Quantity Available"
        ,"ETL_LOAD_TIMESTAMP" AS "ETL Load Timestamp"
    FROM BOS_DB.RAW.RIVERY_NS_INVENTORY_BALANCE_DAILY
)

SELECT *
FROM source