{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "InternalId" AS "Internal ID"
        ,"ScriptId" AS "Script ID"
        ,"Name" AS "Name"
    FROM BOS_DB.RAW."ns_CustomTransactions"
)

SELECT *
FROM source