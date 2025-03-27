{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "ALLLOCKED" AS "All Locked"
        ,"ALLOWNONGLCHANGES" AS "Allow Non-GL Changes"
        ,"APLOCKED" AS "AP Locked"
        ,"ARLOCKED" AS "AR Locked"
        ,"CLOSED" AS "Closed"
        ,"CLOSEDONDATE" AS "Closed On Date"
        ,"ENDDATE" AS "End Date"
        ,"ID" AS "ID Accounting Period"
        ,"ISADJUST" AS "Is Adjust"
        ,"ISINACTIVE" AS "Is Inactive"
        ,"ISPOSTING" AS "Is Posting"
        ,"ISQUARTER" AS "Is Quarter"
        ,"ISYEAR" AS "Is Year"
        ,"LASTMODIFIEDDATE" AS "Last Modified Date"
        ,"PARENT" AS "Parent"
        ,"PERIODNAME" AS "Period Name"
        ,"STARTDATE" AS "Start Date"

        -- New Column
        ,"YEAR" AS "Year"

        /*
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
        */
    FROM BOS_DB.RAW.RIVERY_NS_ACCOUNTINGPERIOD
)

SELECT *
FROM source
