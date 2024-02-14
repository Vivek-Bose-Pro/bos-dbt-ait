{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "InternalId" AS "Custom Transactions Internal ID"
        ,"ScriptId" AS "Custom Transcations Script ID"
        ,"Name" AS "Name"
    FROM BOS_DB.RAW."ns_CustomTransactions"
)

SELECT *
FROM source