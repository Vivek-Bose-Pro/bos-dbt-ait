{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "Id" AS "ID"
        ,"DistributorId" AS "Distributor ID"
        ,"ReplacedById" AS "Replaced By ID"
        ,"LatestId" AS "Latest ID"
        ,"AccountNumber" AS "Account Number"
        ,"Name" AS "Name"
        ,"Address" AS "Address"
        ,"Locality" AS "Locality"
        ,"AdministrativeArea" AS "Administrative Area"
        ,"PostalCode" AS "Postal Code"
        ,"Country" AS "Country"
        ,"IncompleteAddress" AS "Incomplete Address"
        ,"ProxyAccountNumber" AS "Proxy Account Number"
        ,"VerifiedByService" AS "Verified By Service"
        ,"VisuallyInspected" AS "Visually Inspected"
        ,"ResearchNeeded" AS "Research Needed"
        ,"DbDateAdded" AS "DB Date Added"
        ,"DbDateModified" AS "DB Date Modified"
        ,"TerritoryIdentifier" AS "Territory Identifier"
        ,"IsSoldTo" AS "Is Sold To"
    FROM BOS_DB.RAW."prodb_ReceivedAddresses"
)

SELECT *
FROM source