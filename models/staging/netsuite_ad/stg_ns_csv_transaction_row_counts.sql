{{config(schema='STAGING',enabled=true,materialized='table')}}

WITH source AS (
    SELECT
        "TRANSACTION_ID" AS "Transaction ID"
        ,"ROW_COUNT" AS "Row Count"
        ,"MAX_LINE_SEQUENCE_NUMBER" AS "Max Line Sequence Number"
        ,"RECORD_TYPE" AS "Record Type"
        ,'2025-02-02' AS "ETL Load Timestamp"
    FROM BOS_DB.RAW.NS_CSV_TRANSACTION_ROW_COUNTS
)

SELECT *
FROM source