{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "ValueId" AS "Billing Type Value ID"
        ,"Abbreviation" AS "Abbreviation"
        ,"IsInactive" AS "Is Inactive"
        ,"Value" AS "Billing Type Value"
    FROM BOS_DB.RAW."ns_Billing Type"
)

SELECT *
FROM source