{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "InternalId" AS "Price Level Internal ID"
        ,"Discountpct" AS "Discount Percentage"
        ,"ExternalId" AS "Price Level External ID"
        ,"IsInactive" AS "Is Inactive"
        ,"IsOnline" AS "Is Online"
        ,"Name" AS "Price Level Name"
        ,"UpdateExistingPrices" AS "Update Existing Prices"
    FROM BOS_DB.RAW."ns_PriceLevel"
)

SELECT *
FROM source