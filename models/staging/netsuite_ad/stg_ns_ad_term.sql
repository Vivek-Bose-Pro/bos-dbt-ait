{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "DATEDRIVEN" AS "Date Driven"
        ,"DAYDISCOUNTEXPIRES" AS "Day Discount Expires"
        ,"DAYOFMONTHNETDUE" AS "Day Of Month Net Due"
        ,"DAYSUNTILEXPIRY" AS "Days Until Expiry"
        ,"DAYSUNTILNETDUE" AS "Days Until Net Due"
        ,"DISCOUNTPERCENT" AS "Discount Percent"
        ,"DISCOUNTPERCENTDATEDRIVEN" AS "Discount Percent Date Driven"
        ,"DUENEXTMONTHIFWITHINDAYS" AS "Due Next Month If Within Days"
        ,"EXTERNALID" AS "External ID"
        ,"ID" AS "ID"
        ,"INSTALLMENT" AS "Installment"
        ,"ISINACTIVE" AS "Is Inactive"
        ,"LASTMODIFIEDDATE" AS "Last Modified Date"
        ,"NAME" AS "Name"
        ,"PAYTAXUPFRONT" AS "Pay Tax Upfront"
        ,"PREFERRED" AS "Preferred"
        ,"RECURRENCECOUNT" AS "Recurrence Count"
        ,"RECURRENCEFREQUENCY" AS "Recurrence Frequency"
        ,"REPEATEVERY" AS "Repeat Every"
        ,"SPLITEVENLY" AS "Split Evenly"
    FROM BOS_DB.RAW.RIVERY_NS_TERM
)

SELECT *
FROM source