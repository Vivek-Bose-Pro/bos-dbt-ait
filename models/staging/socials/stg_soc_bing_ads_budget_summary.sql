{{ config(schema="STAGING", enabled=true) }}

WITH
    source AS (
        select
            "ACCOUNTNAME" as "Account Name",
            "ACCOUNTNUMBER" as "Account Number",
            "ACCOUNTID" as "Account ID",
            "CAMPAIGNNAME" as "Campaign Name",
            "CAMPAIGNID" as "Campaign ID",
            "DATE" as "Date",
            "CURRENCYCODE" as "Currency Code",
            "MONTHLYBUDGET" as "Monthly Budget",
            "DAILYSPEND" as "Daily Spend",
            "MONTHTODATESPEND" as "Month-to-Date Spend",
            "_RIVERY_RIVER_ID" as "Rivery River ID",
            "_RIVERY_RUN_ID" as "Rivery Run ID",
            "_RIVERY_LAST_UPDATE" as "Rivery Last Update"
        from bos_db.raw.bing_ads_budget_summary
    )
SELECT *
FROM source
