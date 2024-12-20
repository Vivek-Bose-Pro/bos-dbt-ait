{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        SAP_ACCOUNT	AS "SAP Account"
        ,SAP_ACCOUNT_DESCRIPTION AS "SAP Account Description"
        ,SAP_MRA_LEVEL_10 AS "SAP MRA Level 10"
        ,NETSUITE_ACCOUNT AS "NetSuite Account"
        ,NETSUITE_ACCOUNT_DESCRIPTION AS "NetSuite Account Description"
        ,NOTE AS "Note"
        --SAP_ACCOUNT AS "SAP Account"
        --,SAP_ACCOUNT_DESCRIPTION AS "SAP Account Description"
        --,NS_ACCOUNT AS "NetSuite Account"
        --,NS_ACCOUNT_DESCRIPTION AS "NetSuite Account Description"
    FROM BOS_DB.RAW.SAP_TO_NS_UPDATED_GL_ACCOUNT_MAPPING
)

SELECT *
FROM source