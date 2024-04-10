{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
            "ACCOUNTINGBOOK_CONSOLIDATEDEXCHANGERATE" AS "Accounting Book Consolidated Exchange Rate"
            ,"AVERAGERATE_CONSOLIDATEDEXCHANGERATE" AS "Average Rate Consolidated Exchange Rate"
            ,"CONSOLIDATEDEXCHANGERATE_PRECOG_KEY" AS "Consolidated Exchange Rate Precog Key"
            ,"CURRENTRATE_CONSOLIDATEDEXCHANGERATE" AS "Current Rate Consolidated Exchange Rate"
            ,"FROMCURRENCY_CONSOLIDATEDEXCHANGERATE" AS "From Currency Consolidated Exchange Rate"
            ,"FROMSUBSIDIARY_CONSOLIDATEDEXCHANGERATE" AS "From Subsidiary Consolidated Exchange Rate"
            ,"HISTORICALRATE_CONSOLIDATEDEXCHANGERATE" AS "Historical Rate Consolidated Exchange Rate"
            ,"ID_CONSOLIDATEDEXCHANGERATE" AS "ID Consolidated Exchange Rate"
            ,"POSTINGPERIOD_CONSOLIDATEDEXCHANGERATE" AS "Posting Period Consolidated Exchange Rate"
            ,"PRECOG_DELTA_KEY_CONSOLIDATEDEXCHANGERATE" AS "Precog Delta Key Consolidated Exchange Rate"
            ,"TOCURRENCY_CONSOLIDATEDEXCHANGERATE" AS "To Currency Consolidated Exchange Rate"
            ,"TOSUBSIDIARY_CONSOLIDATEDEXCHANGERATE" AS "To Subsidiary Consolidated Exchange Rate"
            ,"PRECOG_DELTA_VERSION_CONSOLIDATEDEXCHANGERATE" AS "Precog Delta Version Consolidated Exchange Rate"
    FROM BOS_DB.BOS_NET_SUITE_SUITE_ANALYTICS_CONNECT_9101344.CONSOLIDATEDEXCHANGERATE
)

SELECT *
FROM source
