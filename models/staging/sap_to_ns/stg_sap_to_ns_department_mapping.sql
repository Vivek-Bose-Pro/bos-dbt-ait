{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT *
        SAP_COST_CENTER AS "SAP Cost Center"
        ,SAP_COST_CENTER_DESCRIPTION AS "SAP Cost Center Description"
        ,NETSUITE_COST_CENTER AS "NetSuite Cost Center"
        ,NETSUITE_COST_CENTER_DESCRIPTION AS "NetSuite Cost Center Description"
    FROM BOS_DB.RAW.SAP_TO_NS_DEPARTMENT_MAPPING
)

SELECT *
FROM source