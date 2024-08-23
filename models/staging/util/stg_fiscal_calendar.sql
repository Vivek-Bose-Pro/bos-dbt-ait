{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        DATE AS "Date"
        ,"Calendar Month (Number)" AS "Calendar Month (Number)"
        ,"Calendar Quarter (Number)" AS "Calendar Quarter (Number)"
        ,"Calendar Year (Number)" AS "Calendar Year (Number)"
        ,DAY_OF_CALENDAR_MONTH AS "Day Of Calendar Month"
        ,DAY_OF_CALENDAR_YEAR AS "Day Of Calendar Year"
        ,DAY_OF_FISCAL_MONTH AS "Day Of Fiscal Month"
        ,DAY_OF_FISCAL_YEAR AS "Day Of Fiscal Year"
        ,"Day of Week (Number)" AS "Day Of Week (Number)"
        ,DAYS_IN_CALENDAR_MONTH AS "Days In Calendar Month"
        ,DAYS_IN_FISCAL_MONTH AS "Days In Fiscal Month"
        ,DAYS_IN_FISCAL_WEEK AS "Days In Fiscal Week"
        ,FIRST_DATE_IN_CALENDAR_MONTH AS "First Date In Calendar Month"
        ,FIRST_DATE_IN_CALENDAR_WEEK AS "First Date In Calendar Week"
        ,FIRST_DATE_IN_FISCAL_MONTH AS "First Date In Fiscal Month"
        ,FIRST_DATE_IN_FISCAL_WEEK AS "First Date In Fiscal Week"
        ,FISCAL_MONTH AS "Fiscal Month"
        ,"Fiscal Month (Number)" AS "Fiscal Month (Number)"
        ,FISCAL_QUARTER AS "Fiscal Quarter"
        ,"Fiscal Quarter (Number)" AS "Fiscal Quarter (Number)"
        ,FISCAL_MONTH_INDEX AS "Fiscal Month Index"
        ,FISCAL_WEEK_INDEX AS "Fiscal Week Index"
        ,FISCAL_YEAR AS "Fiscal Year"
        ,"Fiscal Year (Number)" AS "Fiscal Year (Number)"
        ,FISCAL_YEAR_AND_MONTH AS "Fiscal Year And Month"
        ,"Fiscal Year and Period (Number)" AS "Fiscal Year And Period (Number)"
        ,FISCAL_YEAR_AND_WEEK AS "Fiscal Year And Week"
        ,LAST_DATE_IN_CALENDAR_MONTH AS "Last Date In Calendar Month"
        ,LAST_DATE_IN_CALENDAR_WEEK AS "Last Date In Calendar Week"
        ,LAST_DATE_IN_FISCAL_MONTH AS "Last Date In Fiscal Month"
        ,LAST_DATE_IN_FISCAL_WEEK AS "Last Date In Fiscal Week"
        ,LAST_DAY_WITHIN_FISCAL_WEEK_AND_MONTH AS "Last Day Within Fiscal Week And Month"
        ,POSTING_PERIOD AS "Posting Period"
        ,WEEK_OF_CALENDAR_YEAR AS "Week Of Calendar Year"
        ,WEEK_OF_FISCAL_YEAR AS "Week Of Fiscal Year"
        ,"Week of Fiscal Year (Number)" AS "Week Of Fiscal Year (Number)"
        ,CALENDAR_WEEK_INDEX AS "Calendar Week Index"
        ,FISCAL_MONTH_ABBREVIATION AS "Fiscal Month Abbreviation"
        ,"Fiscal Month Abbreviation (Ordered)" AS "Fiscal Month Abbreviation (Ordered)"
        ,FISCAL_YEAR_INDEX AS "Fiscal Year Index"
    FROM BOS_DB.RAW.FISCAL_CALENDAR
)

SELECT *
FROM source