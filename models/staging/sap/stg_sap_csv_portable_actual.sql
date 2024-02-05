{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "Line Item Label"
        ,"Fiscal Month"
        ,"Amount Legal at USD Actual"
    FROM BOS_DB.RAW."sap_csv_portable_actual"
)

SELECT *
FROM source