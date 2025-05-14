{{config(schema='STAGING',enabled=false)}}

WITH source AS (
    SELECT
        ID AS "ID"
        ,ACCOUNTINGBOOK AS "Accounting Book"
        ,CAST(AVERAGERATE AS NUMBER(30,15)) AS "Average Rate"
        ,CAST(CURRENTRATE AS NUMBER(30,15)) AS "Current Rate"
        ,FROMCURRENCY AS "From Currency"
        ,FROMSUBSIDIARY AS "From Subsidiary"
        ,CAST(HISTORICALRATE AS NUMBER(30,15)) AS "Historical Rate"
        ,POSTINGPERIOD AS "Posting Period"
        ,TOCURRENCY AS "To Currency"
        ,TOSUBSIDIARY AS "To Subsidiary"

        -- New Columns
        ,EXTERNALID AS "External ID"

        /*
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
        */
    FROM BOS_DB.RAW.RIVERY_NS_CONSOLIDATEDEXCHANGERATE
)

SELECT *
FROM source