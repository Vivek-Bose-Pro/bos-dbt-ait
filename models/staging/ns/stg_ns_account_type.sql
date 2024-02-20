{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "ValueId" AS "Account Type Value ID"
        ,"Abbreviation" AS "Account Type Abbreviation"
        ,"IsInactive" AS "Is Inactive"
        ,"Value" AS "Account Type Value"
    FROM BOS_DB.RAW."ns_Account Type"
)

SELECT *
FROM source