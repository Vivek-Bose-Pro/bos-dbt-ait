{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM BOS_DB.ANALYTICS_STAGING.STG_SAP_DIM_GFS_SYSTEM_TABLE
)

SELECT *
FROM source