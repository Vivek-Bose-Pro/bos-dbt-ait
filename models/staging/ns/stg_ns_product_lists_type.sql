{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "ValueId" AS "Value ID"
        ,"Abbreviation" AS "Abbreviation"
        ,"IsInactive" AS "Is Inactive"
        ,"Value" AS "Value"
    FROM BOS_DB.RAW."ns_Product Lists Type"
)

SELECT *
FROM source