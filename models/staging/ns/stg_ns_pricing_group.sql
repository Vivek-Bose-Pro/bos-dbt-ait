{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "InternalId" AS "Pricing Group Internal ID"
        ,"ExternalId" AS "Pricing Group External ID"
        ,"IsInactive" AS "Is Inactive"
        ,"Name" AS "Name"
    FROM BOS_DB.RAW."ns_PricingGroup"
)

SELECT *
FROM source