{{config(schema='STAGING',enabled=true)}}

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
    FROM BOS_DB.RAW.RIVERY_NS_PREVIOUSTRANSACTIONLINELINK
)

SELECT *
FROM source