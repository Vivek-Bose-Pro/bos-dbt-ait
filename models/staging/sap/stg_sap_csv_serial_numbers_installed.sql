{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        NULLIF("DELIVERY_NUMBER", '#') AS "Delivery Number"
        ,NULLIF("DELIVERY_LINE", '#') AS "Delivery Line"
        ,TO_DATE(NULLIF("SHIP_DATE", '#')) AS "Ship Date"
        ,NULLIF("SERIAL_NUMBER", '#') AS "Serial Number"
        ,NULLIF("TRACKING_NUMBER", '#') AS "Tracking Number"
        ,NULLIF("MATERIAL", '#') AS "Material"
        ,NULLIF("SHIPPING_POINT", '#') AS "Shipping Point"
        ,NULLIF("Sold-to Number", '#') AS "Sold-to Number"
        ,NULLIF("DELIVERY_QUANTITY", '#') AS "Delivery Quantity"
        ,NULLIF("SALES_DOCUMENT", '#') AS "Sales Document"
        ,NULLIF("SALES_ORDER_LINE", '#') AS "Sales Order Line"
    FROM BOS_DB.SAP.SAP_SERIAL_NUMBERS_INSTALLED_SI
)

SELECT *
FROM source