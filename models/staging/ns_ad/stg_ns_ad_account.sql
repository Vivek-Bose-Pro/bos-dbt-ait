{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "ACCOUNT_PRECOG_KEY" AS "Account Precog Key"
        ,"ACCOUNTSEARCHDISPLAYNAME_ACCOUNT" AS "Account Search Display Name Account"
        ,"ACCOUNTSEARCHDISPLAYNAMECOPY_ACCOUNT" AS "Account Search Display Name Copy Account"
        ,"ACCTNUMBER_ACCOUNT" AS "Account Number Account"
        ,"ACCTTYPE_ACCOUNT" AS "Account Type Account"
        ,"CASHFLOWRATE_ACCOUNT" AS "Cash Flow Rate Account"
        ,"CURRENCY_ACCOUNT" AS "Currency Account"
        ,"CUSTRECORD_FAM_ACCOUNT_SHOWINFIXEDASSET_ACCOUNT" AS "Custrecord Fam Account Showin Fixed Asset Account"
        ,"DESCRIPTION_ACCOUNT" AS "Description Account"
        ,"DISPLAYNAMEWITHHIERARCHY_ACCOUNT" AS "Display Name With Hierarchy Account"
        ,"ELIMINATE_ACCOUNT" AS "Eliminate Account"
        ,"EXTERNALID_ACCOUNT" AS "External ID Account"
        ,"FULLNAME_ACCOUNT" AS "Full Name Account"
        ,"GENERALRATE_ACCOUNT" AS "General Rate Account"
        ,"ID_ACCOUNT" AS "ID Account"
        ,"INCLUDECHILDREN_ACCOUNT" AS "Include Children Account"
        ,"INVENTORY_ACCOUNT" AS "Inventory Account"
        ,"ISINACTIVE_ACCOUNT" AS "Is Inactive Account"
        ,"ISSUMMARY_ACCOUNT" AS "Is Summary Account"
        ,"LASTMODIFIEDDATE_ACCOUNT" AS "Last Modified Date Account"
        ,"PARENT_ACCOUNT" AS "Parent Account"
        ,"PRECOG_DELTA_KEY_ACCOUNT" AS "Precog Delta Key Account"
        ,"PRECOG_DELTA_VERSION_ACCOUNT" AS "Precog Delta Version Account"
        ,"RECONCILEWITHMATCHING_ACCOUNT" AS "Reconcile With Matching Account"
        ,"REVAL_ACCOUNT" AS "Reval Account"
        ,"SSPECACCT_ACCOUNT" AS "Sspecacct Account"
        ,"SUBSIDIARY_ACCOUNT" AS "Subsidiary Account"
    FROM BOS_DB.BOS_NET_SUITE_SUITE_ANALYTICS_CONNECT_9101344.ACCOUNT
)

SELECT *
FROM source
