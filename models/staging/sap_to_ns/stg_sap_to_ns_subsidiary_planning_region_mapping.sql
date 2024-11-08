{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        MANAGEMENT_REPORTING_ENTITY_KEY AS "Management Reporting Entity Key"
        ,SUBSIDIARY_ID AS "Subsidiary ID"
        ,PLANNING_REGION_ID AS "Planning Region ID"
    FROM BOS_DB.RAW.SAP_TO_NS_subsidiary_planning_region_mapping
)

SELECT *
FROM source