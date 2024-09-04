{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "InternalId" AS "Internal ID"
        ,"ActualDeliveryDate" AS "Actual Delivery Date"
        ,"ActualShippingDate" AS "Actual Shipping Date"
        ,"BillOfLading" AS "Bill Of Lading"
        ,"Carrier Service Level" AS "Carrier Service Level"
        ,"CustomForm_InternalId" AS "Custom Form Internal ID"
        ,"CustomForm_Name" AS "Custom Form Name"
        ,"ExpectedDeliveryDate" AS "Expected Delivery Date"
        ,"ExpectedShippingDate" AS "Expected Shipping Date"
        ,"ExternalDocumentNumber" AS "External Document Number"
        ,"ExternalId" AS "External ID"
        ,"ShipmentBaseCurrency_InternalId" AS "Shipment Base Currency Internal ID"
        ,"ShipmentBaseCurrency_Name" AS "Shipment Base Currency Name"
        ,"ShipmentMemo" AS "Shipment Memo"
        ,"ShipmentNumber" AS "Shipment Number"
        ,"ShipmentStatus" AS "Shipment Status"
        ,"VesselNumber" AS "Vessel Number"
    FROM BOS_DB.RAW."ns_InboundShipment"
)

SELECT *
FROM source