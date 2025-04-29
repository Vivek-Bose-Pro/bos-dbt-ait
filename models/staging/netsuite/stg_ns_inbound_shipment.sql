{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        ID AS "Internal ID"
        ,ACTUALDELIVERYDATE AS "Actual Delivery Date"
        ,ACTUALSHIPPINGDATE AS "Actual Shipping Date"
        ,BILLOFLADING AS "Bill Of Lading"
        ,CUSTRECORD_MHI_SERVICE_LEVEL AS "Carrier Service Level"
        ,EXPECTEDDELIVERYDATE AS "Expected Delivery Date"
        ,EXPECTEDSHIPPINGDATE AS "Expected Shipping Date"
        ,EXTERNALDOCUMENTNUMBER AS "External Document Number"
        ,EXTERNALID AS "External ID"
        ,SHIPMENTBASECURRENCY AS "Shipment Base Currency Internal ID"
        ,SHIPMENTMEMO AS "Shipment Memo"
        ,SHIPMENTNUMBER AS "Shipment Number"
        ,SHIPMENTSTATUS AS "Shipment Status"
        ,VESSELNUMBER AS "Vessel Number"

        -- New Columns
        ,LASTMODIFIEDDATE AS "Last Modified Date"
        ,SHIPMENTCREATEDDATE AS "Shipment Created Date"

        /*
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
        */
    FROM BOS_DB.RAW.RIVERY_NS_INBOUNDSHIPMENT
)

SELECT *
FROM source