{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "id" AS "ID"
        ,"accountingbook" AS "Accounting Book"
        ,CAST("averagerate" AS NUMBER(30,15)) AS "Average Rate"
        ,CAST("currentrate" AS NUMBER(30,15)) AS "Current Rate"
        ,"fromcurrency" AS "From Currency"
        ,"fromsubsidiary" AS "From Subsidiary"
        ,CAST("historicalrate" AS NUMBER(30,15)) AS "Historical Rate"
        ,"postingperiod" AS "Posting Period"
        ,"tocurrency" AS "To Currency"
        ,"tosubsidiary" AS "To Subsidiary"
    FROM BOS_DB.RAW."nssql_consolidatedexchangerate"
)

SELECT *
FROM source