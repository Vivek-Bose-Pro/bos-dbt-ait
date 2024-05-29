{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
            "ACCOUNTINGPERIOD_PRECOG_KEY" AS "Accounting Period Precog Key"
            ,"ALLLOCKED_ACCOUNTINGPERIOD" AS "All Locked"
            ,"ALLOWNONGLCHANGES_ACCOUNTINGPERIOD" AS "Allow Non-GL Changes"
            ,"APLOCKED_ACCOUNTINGPERIOD" AS "AP Locked"
            ,"ARLOCKED_ACCOUNTINGPERIOD" AS "AR Locked"
            ,"CLOSED_ACCOUNTINGPERIOD" AS "Closed"
            ,"CLOSEDONDATE_ACCOUNTINGPERIOD" AS "Closed On Date"
            ,"ENDDATE_ACCOUNTINGPERIOD" AS "End Date"
            ,"ID_ACCOUNTINGPERIOD" AS "ID Accounting Period"
            ,"ISADJUST_ACCOUNTINGPERIOD" AS "Is Adjust"
            ,"ISINACTIVE_ACCOUNTINGPERIOD" AS "Is Inactive"
            ,"ISPOSTING_ACCOUNTINGPERIOD" AS "Is Posting"
            ,"ISQUARTER_ACCOUNTINGPERIOD" AS "Is Quarter"
            ,"ISYEAR_ACCOUNTINGPERIOD" AS "Is Year"
            ,"LASTMODIFIEDDATE_ACCOUNTINGPERIOD" AS "Last Modified Date"
            ,"PARENT_ACCOUNTINGPERIOD" AS "Parent"
            ,"PERIODNAME_ACCOUNTINGPERIOD" AS "Period Name"
            ,"PRECOG_DELTA_KEY_ACCOUNTINGPERIOD" AS "Precog Delta Key"
            ,"PRECOG_DELTA_VERSION_ACCOUNTINGPERIOD" AS "Precog Delta Version"
            ,"STARTDATE_ACCOUNTINGPERIOD" AS "Start Date"
    FROM BOS_DB.BOS_NET_SUITE_SUITE_ANALYTICS_CONNECT_9101344.ACCOUNTINGPERIOD
)

SELECT *
FROM source
