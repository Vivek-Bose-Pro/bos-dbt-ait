{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        SALES_ORGANIZATION,
        SALES_OFFICE,
        SALES_GROUP,
        COUNTRY,
        PLANNING_REGION_ID,
        GCS,
        SUBSIDIARY_ID
    FROM BOS_DB.RAW.SAP_TO_NETSUITE_SUB_REG_MAP
)

SELECT *
FROM source