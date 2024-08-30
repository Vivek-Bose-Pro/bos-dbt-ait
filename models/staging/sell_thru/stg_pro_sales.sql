{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "Id" AS "ID"
        ,"POSReportDate" AS "POS Report Date"
        ,"TransactionDate" AS "Transaction Date"
        ,"DistributorId" AS "Distributor ID"
        ,"TransactionId" AS "Transaction ID"
        ,"DealRegistrationId" AS "Deal Registration ID"
        ,"SoldToRAId" AS "Sold To RA ID"
        ,"SoldToMSDId" AS "Sold To MSD ID"
        ,"SoldToRepId" AS "Sold To Rep ID"
        ,"ShipToRAId" AS "Ship To RA ID"
        ,"ShipToMSDId" AS "Ship To MSD ID"
        ,"ShipToRepId" AS "Ship To Rep ID"
        ,"SellInRepId" AS "Sell-In Rep ID"
        ,"Material" AS "Material"
        ,"Quantity" AS "Quantity"
        ,"Value" AS "Value"
        ,"DbDateAdded" AS "DB Date Added"
        ,"DbDateModified" AS "DB Date Modified"
        ,"DefaultSoldToRepId" AS "Default Sold To Rep ID"
        ,"DefaultShipToRepId" AS "Default Ship To Rep ID"
        ,"DistributorCost" AS "Distributor Cost"
        ,"TransactionCurrency" AS "Transaction Currency"
        ,"RetailPriceExcludingVAT" AS "Retail Price Excluding VAT"
        ,"RetailCurrency" AS "Retail Currency"
        ,"SellingOffice" AS "Selling Office"
    FROM BOS_DB.RAW."prodb_Sales"
)

SELECT *
FROM source