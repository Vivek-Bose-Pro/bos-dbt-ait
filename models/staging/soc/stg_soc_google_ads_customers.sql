{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        SELECT 
            "CUSTOMER_AUTOTAGGINGENABLED" AS "Customer Auto Tagging Enabled"
            ,"CUSTOMER_CALLREPORTINGSETTING_CALLCONVERSIONACTION" AS "Customer Call Reporting Setting Call Conversion Action"
            ,"CUSTOMER_CALLREPORTINGSETTING_CALLCONVERSIONREPORTINGENABLED" AS "Customer Call Reporting Setting Call Conversion Reporting Enabled"
            ,"CUSTOMER_CALLREPORTINGSETTING_CALLREPORTINGENABLED" AS "Customer Call Reporting Setting Call Reporting Enabled"
            ,"CUSTOMER_CONVERSIONTRACKINGSETTING_CONVERSIONTRACKINGID" AS "Customer Conversion Tracking Setting Conversion Tracking ID"
            ,"CUSTOMER_CONVERSIONTRACKINGSETTING_CROSSACCOUNTCONVERSIONTRACKINGID" AS "Customer Conversion Tracking Setting Cross-Account Conversion Tracking ID"
            ,"CUSTOMER_CURRENCYCODE" AS "Customer Currency Code"
            ,"CUSTOMER_DESCRIPTIVENAME" AS "Customer Descriptive Name"
            ,"CUSTOMER_FINALURLSUFFIX" AS "Customer Final URL Suffix"
            ,"CUSTOMER_HASPARTNERSBADGE" AS "Customer Has Partners Badge"
            ,"CUSTOMER_ID" AS "Customer ID"
            ,"CUSTOMER_MANAGER" AS "Customer Manager"
            ,"CUSTOMER_OPTIMIZATIONSCORE" AS "Customer Optimization Score"
            ,"CUSTOMER_OPTIMIZATIONSCOREWEIGHT" AS "Customer Optimization Score Weight"
            ,"CUSTOMER_PAYPERCONVERSIONELIGIBILITYFAILUREREASONS" AS "Customer Pay Per Conversion Eligibility Failure Reasons"
            ,"CUSTOMER_REMARKETINGSETTING_GOOGLEGLOBALSITETAG" AS "Customer Remarketing Setting Google Global Site Tag"
            ,"CUSTOMER_RESOURCENAME" AS "Customer Resource Name"
            ,"CUSTOMER_TESTACCOUNT" AS "Customer Test Account"
            ,"CUSTOMER_TIMEZONE" AS "Customer Timezone"
            ,"CUSTOMER_TRACKINGURLTEMPLATE" AS "Customer Tracking URL Template"
        FROM bos_db.raw.google_ads_customers
    )
    SELECT *
    FROM source