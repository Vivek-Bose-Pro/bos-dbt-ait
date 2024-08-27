{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "ACCOUNT_PRECOG_KEY" AS "Account Precog Key"
        ,"ACCOUNTSEARCHDISPLAYNAME_ACCOUNT" AS "Account Search Display Name"
        ,"ACCOUNTSEARCHDISPLAYNAMECOPY_ACCOUNT" AS "Account Search Display Name Copy"
        ,"ACCTNUMBER_ACCOUNT" AS "Account Number"
        ,"ACCTTYPE_ACCOUNT" AS "Account Type"
        ,"CASHFLOWRATE_ACCOUNT" AS "Cash Flow Rate"
        ,"CURRENCY_ACCOUNT" AS "Currency"
        ,"CUSTRECORD_FAM_ACCOUNT_SHOWINFIXEDASSET_ACCOUNT" AS "Custrecord Fam Account Showin Fixed Asset"
        ,"DESCRIPTION_ACCOUNT" AS "Description"
        ,"DISPLAYNAMEWITHHIERARCHY_ACCOUNT" AS "Display Name With Hierarchy"
        ,"ELIMINATE_ACCOUNT" AS "Eliminate"
        ,"EXTERNALID_ACCOUNT" AS "External ID"
        ,"FULLNAME_ACCOUNT" AS "Full Name"
        ,"GENERALRATE_ACCOUNT" AS "General Rate"
        ,"ID_ACCOUNT" AS "ID"
        ,"INCLUDECHILDREN_ACCOUNT" AS "Include Children"
        ,"INVENTORY_ACCOUNT" AS "Inventory"
        ,"ISINACTIVE_ACCOUNT" AS "Is Inactive"
        ,"ISSUMMARY_ACCOUNT" AS "Is Summary"
        ,"LASTMODIFIEDDATE_ACCOUNT" AS "Last Modified Date"
        ,"PARENT_ACCOUNT" AS "Parent"
        ,"PRECOG_DELTA_KEY_ACCOUNT" AS "Precog Delta Key"
        ,"PRECOG_DELTA_VERSION_ACCOUNT" AS "Precog Delta Version"
        ,"RECONCILEWITHMATCHING_ACCOUNT" AS "Reconcile With Matching"
        ,"REVAL_ACCOUNT" AS "Reval"
        ,"SSPECACCT_ACCOUNT" AS "Sspecacct"
        ,"SUBSIDIARY_ACCOUNT" AS "Subsidiary"
    FROM BOS_DB.BOS_NET_SUITE_SUITE_ANALYTICS_CONNECT_9101344.ACCOUNT
)

SELECT *
FROM source
