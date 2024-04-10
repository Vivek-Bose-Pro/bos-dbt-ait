{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
            "CURRENCY_PRECOG_KEY" AS "Currency Precog Key"
            ,"CURRENCYPRECISION_CURRENCY" AS "Currency Precision Currency"
            ,"DISPLAYSYMBOL_CURRENCY" AS "Display Symbol Currency"
            ,"EXCHANGERATE_CURRENCY" AS "Exchange Rate Currency"
            ,"FXRATEUPDATETIMEZONE_CURRENCY" AS "FX Rate Update Time Zone Currency"
            ,"ID_CURRENCY" AS "ID Currency"
            ,"INCLUDEINFXRATEUPDATES_CURRENCY" AS "Include in FX Rate Updates Currency"
            ,"ISBASECURRENCY_CURRENCY" AS "Is Base Currency Currency"
            ,"ISINACTIVE_CURRENCY" AS "Is Inactive Currency"
            ,"LASTMODIFIEDDATE_CURRENCY" AS "Last Modified Date Currency"
            ,"NAME_CURRENCY" AS "Name Currency"
            ,"OVERRIDECURRENCYFORMAT_CURRENCY" AS "Override Currency Format Currency"
            ,"PRECOG_DELTA_KEY_CURRENCY" AS "Precog Delta Key Currency"
            ,"SYMBOL_CURRENCY" AS "Symbol Currency"
            ,"SYMBOLPLACEMENT_CURRENCY" AS "Symbol Placement Currency"
            ,"PRECOG_DELTA_VERSION_CURRENCY" AS "Precog Delta Version Currency"
    FROM BOS_DB.BOS_NET_SUITE_SUITE_ANALYTICS_CONNECT_9101344.CURRENCY
)

SELECT *
FROM source
