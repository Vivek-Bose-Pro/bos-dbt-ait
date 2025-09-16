{{ config(schema='STAGING') }}

WITH source AS (
    SELECT
        ID   AS "Approval Process Id",
        NAME AS "Approval Process Stage"
    FROM BOS_DB.RAW."RIVERY_NS_CUSTOMLIST_BOSE_APPROVAL_PROCESS"
)

SELECT *
FROM source