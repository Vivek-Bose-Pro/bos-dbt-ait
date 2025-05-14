{{config(schema='STAGING',enabled=false,materialized='incremental',tags=["once_daily"])}}

WITH source AS (
    SELECT
        "FOREIGNAMOUNT" AS "Foreign Amount"
        ,"LASTMODIFIEDDATE" AS "Last Modified Date"
        ,"LINKTYPE" AS "Link Type"
        ,"NEXTDOC" AS "Next Document"
        ,"NEXTLINE" AS "Next Line"
        ,"NEXTTYPE" AS "Next Type"
        ,"PREVIOUSDOC" AS "Previous Document"
        ,"PREVIOUSLINE" AS "Previous Line"
        ,"PREVIOUSTYPE" AS "Previous Type"
        ,"CHANGEDTRANSACTION" AS "Changed Transaction"
        ,"ETL_LOAD_TIMESTAMP" AS "ETL Load Timestamp"
    FROM BOS_DB.RAW.RIVERY_NS_TRANSACTION_LINE_LINKS_DAILY
)

SELECT *
FROM source