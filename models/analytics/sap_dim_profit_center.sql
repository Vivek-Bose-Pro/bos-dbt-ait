{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM BOS_DB.ANALYTICS_STAGING.STG_SAP_DIM_PROFIT_CENTER
)

SELECT *
FROM source