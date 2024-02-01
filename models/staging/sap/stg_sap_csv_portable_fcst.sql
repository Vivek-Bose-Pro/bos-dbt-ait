{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "Line Item Label"
        ,"Fiscal Month"
        ,"Fcst at USD Plan"
        ,"FY" AS "Fiscal Year"
    FROM BOS_DB.RAW."sap_csv_portable_fcst"
)

SELECT *
FROM source