{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM BOS_DB.ANALYTICS_STAGING.STG_SAP_DIM_MRA_PL_WITH_SPEND
)

SELECT *
FROM source