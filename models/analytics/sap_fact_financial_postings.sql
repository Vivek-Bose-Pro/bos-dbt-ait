{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM BOS_DB.ANALYTICS_STAGING.STG_SAP_FCT_FINANCIAL_POSTINGS
)

SELECT *
FROM source