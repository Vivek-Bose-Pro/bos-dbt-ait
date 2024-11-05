{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        SAP_PROFIT_CENTER AS "SAP Profit Center"
        ,CLASS_ID AS "Class ID"
    FROM BOS_DB.RAW.SAP_TO_NS_PROFIT_CENTERS_GAP
)

SELECT *
FROM source