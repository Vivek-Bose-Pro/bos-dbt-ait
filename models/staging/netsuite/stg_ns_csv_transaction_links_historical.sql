{{config(schema='STAGING',enabled=true,materialized='table')}}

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
        ,'2025-02-18' AS "ETL Load Timestamp"
    FROM BOS_DB.RAW.NS_CSV_LINKED_TRANSACTIONS
)

SELECT *
FROM source