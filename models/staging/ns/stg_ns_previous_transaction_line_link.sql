{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "foreignamount" AS "Foreign Amount"
        ,"linktype" AS "Link Type"
        ,"nextdoc" AS "Next Document"
        ,"nextline" AS "Next Line"
        ,"nexttype" AS "Next Type"
        ,"previousdoc" AS "Previous Document"
        ,"previousline" AS "Previous Line"
        ,"previoustype" AS "Previous Type"
        ,"lastmodifieddate" AS "Last Modified Date"
    FROM BOS_DB.RAW."nssql_PreviousTransactionLineLink"
)

SELECT *
FROM source