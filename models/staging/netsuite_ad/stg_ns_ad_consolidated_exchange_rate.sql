{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "ACCOUNTINGBOOK" AS "Accounting Book Consolidated Exchange Rate"
        ,"AVERAGERATE" AS "Average Rate"
        ,"CURRENTRATE" AS "Current Rate"
        ,"FROMCURRENCY" AS "From Currency"
        ,"FROMSUBSIDIARY" AS "From Subsidiary"
        ,"HISTORICALRATE" AS "Historical Rate"
        ,"ID" AS "ID Consolidated Exchange Rate"
        ,"POSTINGPERIOD" AS "Posting Period"
        ,"TOCURRENCY" AS "To Currency"
        ,"TOSUBSIDIARY" AS "To Subsidiary"

        -- New Column
        ,"EXTERNALID" AS "External ID"

        /*
        "ACCOUNTINGBOOK_CONSOLIDATEDEXCHANGERATE" AS "Accounting Book Consolidated Exchange Rate"
        ,"AVERAGERATE_CONSOLIDATEDEXCHANGERATE" AS "Average Rate"
        ,"CONSOLIDATEDEXCHANGERATE_PRECOG_KEY" AS "Consolidated Exchange Rate Precog Key"
        ,"CURRENTRATE_CONSOLIDATEDEXCHANGERATE" AS "Current Rate"
        ,"FROMCURRENCY_CONSOLIDATEDEXCHANGERATE" AS "From Currency"
        ,"FROMSUBSIDIARY_CONSOLIDATEDEXCHANGERATE" AS "From Subsidiary"
        ,"HISTORICALRATE_CONSOLIDATEDEXCHANGERATE" AS "Historical Rate"
        ,"ID_CONSOLIDATEDEXCHANGERATE" AS "ID Consolidated Exchange Rate"
        ,"POSTINGPERIOD_CONSOLIDATEDEXCHANGERATE" AS "Posting Period"
        ,"PRECOG_DELTA_KEY_CONSOLIDATEDEXCHANGERATE" AS "Precog Delta Key Consolidated Exchange Rate"
        ,"TOCURRENCY_CONSOLIDATEDEXCHANGERATE" AS "To Currency"
        ,"TOSUBSIDIARY_CONSOLIDATEDEXCHANGERATE" AS "To Subsidiary"
        ,"PRECOG_DELTA_VERSION_CONSOLIDATEDEXCHANGERATE" AS "Precog Delta Version Consolidated Exchange Rate"
        */
    FROM BOS_DB.RAW.RIVERY_NS_CONSOLIDATEDEXCHANGERATE
)

SELECT *
FROM source
