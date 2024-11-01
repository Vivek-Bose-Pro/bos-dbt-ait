{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        SAP_ACCOUNT AS "SAP Account"
        ,SAP_ACCOUNT_DESCRIPTION AS "SAP Account Description"
        ,NS_ACCOUNT AS "NetSuite Account"
        ,NS_ACCOUNT_DESCRIPTION AS "NetSuite Account Description"
    FROM BOS_DB.RAW.SAP_TO_NS_GL_ACCOUNT_MAPPING
)

SELECT *
FROM source