{{config(schema='STAGING',enabled=true,materialized='incremental')}}

WITH source AS (
    SELECT
        "TRANSACTION_ID" AS "Transaction ID"
        ,"ROW_COUNT" AS "Row Count"
        ,"MAX_LINE_SEQUENCE_NUMBER" AS "Max Line Sequence Number"
        ,"RECORD_TYPE" AS "Record Type"
        ,"ETL_LOAD_TIMESTAMP" AS "ETL Load Timestamp"
    FROM BOS_DB.RAW.RIVERY_NS_DELETED_TRANSACTION_LINES_DAILY
)

SELECT *
FROM source