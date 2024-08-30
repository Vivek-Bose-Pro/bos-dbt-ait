{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "Id" AS "ID"
        ,"Name" AS "Name"
        ,"Distributor" AS "Distributor"a
        ,"Details" AS "Details"
        ,"MSDCode" AS "MSD Code"
        ,"DbDateAdded" AS "DB Date Added"
        ,"DbDateModified" AS "DB Date Modified"
        ,"MSDAccountId" AS "MSD Account ID"
        ,"POSSince" AS "POS Since"
        ,"POSFrequency" AS "POS Frequency"
        ,"POSValidThrough" AS "POS Valid Through"
        ,"Active" AS "Active"
    FROM BOS_DB.RAW."prodb_Distributors"
)

SELECT *
FROM source