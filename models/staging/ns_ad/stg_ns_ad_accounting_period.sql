{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
            "ACCOUNTINGPERIOD_PRECOG_KEY" AS "Accounting Period Precog Key"
            ,"ALLLOCKED_ACCOUNTINGPERIOD" AS "All Locked Accounting Period"
            ,"ALLOWNONGLCHANGES_ACCOUNTINGPERIOD" AS "Allow Non-GL Changes Accounting Period"
            ,"APLOCKED_ACCOUNTINGPERIOD" AS "AP Locked Accounting Period"
            ,"ARLOCKED_ACCOUNTINGPERIOD" AS "AR Locked Accounting Period"
            ,"CLOSED_ACCOUNTINGPERIOD" AS "Closed Accounting Period"
            ,"CLOSEDONDATE_ACCOUNTINGPERIOD" AS "Closed On Date Accounting Period"
            ,"ENDDATE_ACCOUNTINGPERIOD" AS "End Date Accounting Period"
            ,"ID_ACCOUNTINGPERIOD" AS "ID Accounting Period"
            ,"ISADJUST_ACCOUNTINGPERIOD" AS "Is Adjust Accounting Period"
            ,"ISINACTIVE_ACCOUNTINGPERIOD" AS "Is Inactive Accounting Period"
            ,"ISPOSTING_ACCOUNTINGPERIOD" AS "Is Posting Accounting Period"
            ,"ISQUARTER_ACCOUNTINGPERIOD" AS "Is Quarter Accounting Period"
            ,"ISYEAR_ACCOUNTINGPERIOD" AS "Is Year Accounting Period"
            ,"LASTMODIFIEDDATE_ACCOUNTINGPERIOD" AS "Last Modified Date Accounting Period"
            ,"PARENT_ACCOUNTINGPERIOD" AS "Parent Accounting Period"
            ,"PERIODNAME_ACCOUNTINGPERIOD" AS "Period Name Accounting Period"
            ,"PRECOG_DELTA_KEY_ACCOUNTINGPERIOD" AS "Precog Delta Key Accounting Period"
            ,"PRECOG_DELTA_VERSION_ACCOUNTINGPERIOD" AS "Precog Delta Version Accounting Period"
            ,"STARTDATE_ACCOUNTINGPERIOD" AS "Start Date Accounting Period"
    FROM BOS_DB.BOS_NET_SUITE_SUITE_ANALYTICS_CONNECT_9101344.ACCOUNTINGPERIOD
)

SELECT *
FROM source
