{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "CURRENCYPRECISION" AS "Currency Precision"
        ,"DISPLAYSYMBOL" AS "Display Symbol"
        ,"EXCHANGERATE" AS "Exchange Rate"
        ,"FXRATEUPDATETIMEZONE" AS "FX Rate Update Time Zone"
        ,"ID" AS "ID"
        ,"INCLUDEINFXRATEUPDATES" AS "Include in FX Rate Updates"
        ,"ISBASECURRENCY" AS "Is Base Currency"
        ,"ISINACTIVE" AS "Is Inactive"
        ,"LASTMODIFIEDDATE" AS "Last Modified Date"
        ,"NAME" AS "Name"
        ,"OVERRIDECURRENCYFORMAT" AS "Override Currency Format"
        ,"SYMBOL" AS "Symbol"
        ,"SYMBOLPLACEMENT" AS "Symbol Placement"

        -- New Column
        ,"EXTERNALID" AS "External ID"

    /*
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
    */
    FROM BOS_DB.RAW.RIVERY_NS_CURRENCY
)

SELECT *
FROM source
