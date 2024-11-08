{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        MANAGEMENT_REPORTING_ENTITY_KEY AS "Management Reporting Entity Key"
        ,SUBSIDIARY_ID AS "Subsidiary ID"
    FROM BOS_DB.RAW.SAP_TO_NS_SUBSIDIARY_MAPPING
)

SELECT *
FROM source