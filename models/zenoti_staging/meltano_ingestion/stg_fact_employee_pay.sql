{{
    config(
        schema='STAGING'
        ,enabled=true
    )
}}

WITH source_data AS (
    SELECT
		FACTEMPLOYEEPAYID as "Fact Employee Pay ID"
		,PAYROLLID as "Payroll ID"
		,EMPLOYEEID as "Employee ID"
		,CENTERID as "Center ID"
		,PODNAME as "Pod Name"
		,TOTALHOURS as "Total Hours"
		,TOTALHOURLYPAY as "Total Hourly Pay"
		,SERVICECOMMISSION as "Service Commission"
		,INTERVALSTARTDATE as "Interval Start Date"
		,INTERVALENDDATE as "Interval End Date"
		,INTERVALTYPE as "Interval Type"
		,PAYROLLSTARTDATE as "Payroll Start Date"
		,PAYROLLENDDATE as "Payroll End Date"
		,PAYPERIODNAME as "Pay Period Display Name"
		,CONSIDERHOURLYPAY as "Consider Hourly Pay"
		,CONSIDERSERVICECOMMISSION as "Consider Service Commission"
		,DONTCONSIDEROTHERCENTERINVOICESFORPAYROLL as "Exclude Other Center Invoices For Payroll"
		,ETLCREATEDBY as "ETL Created By"
		,ETLCREATEDDATE as "ETL Created Date"
		,VOID as "Void"
		,HOURLYORSERVICE as "Hourly Or Service Rate"
		,ORGANIZATIONID as "Organization ID"
		,MAXOFHOURLYPAYORSERVICECOMM as "Maximum Hourly Pay Or Service Commission"
		,SALARY as "Salary"
		,SERVICEHOURS as "Service Hours"
		,NONSERVICECOMMISSION as "Non-Service Commission"
		,TIP as "Tip"
		,SSG as "SSG"
		,NOOFINVOICES as "Number Of Invoices"
		,NOOFREQUESTED as "Number Of Requests"
		,NOOFSERVICES as "Number Of Services"
		,RTBONUS as "RT Bonus"
		,MAXOFHOURLYPAYORSERVICECOMMVALUE as "Maximum Hourly Pay Or Service Commission Value"
		,HOURLYRATE as "Hourly Rate"
		,DEDUCTIONSONTOTALCOMMISSION as "Deductions On Total Commission"
		,SERVICEANDINVOICELEVELDEDUCTIONS as "Service And Invoice Level Deductions"
		,PAYOUT as "Payout"
		,TOTALHOURSWITHROUNDING as "Total Hours With Rounding"
		,DECLAREDTIP as "Declared Tip"
		,TIPSPAIDAMOUNTTHROUGHZENOTI as "Tips Paid Amount Through Zenoti"
		,PRODUCTIONHOURS as "Production Hours"
		,NONPRODUCTIONHOURS as "Nonproduction Hours"
		,OVERTIMEHOURS as "Overtime Hours"
		,OVERTIMEHOURLYPAY as "Overtime Hourly Pay"
		,OVERTIMEMULTIPLIER as "Overtime Multiplier"
        ,_SDC_FILE_NAME as "SDC File Name"
        ,_SDC_LINE_NUMBER as "SDC Line Number"
        ,_SDC_LAST_MODIFIED as "SDC Last Modified"
        ,_SDC_EXTRACTED_AT as "SDC Extracted At"
        ,_SDC_RECEIVED_AT as "SDC Received At"
        ,_SDC_BATCHED_AT as "SDC Batched At"
        ,_SDC_DELETED_AT as "SDC Deleted At"
        ,_SDC_SEQUENCE as "SDC Sequence"
        ,_SDC_TABLE_VERSION as "SDC Table Version"
        ,ROW_NUMBER() OVER (PARTITION BY "Fact Employee Pay ID" ORDER BY "Fact Employee Pay ID", "ETL Created Date" DESC) AS "Fact Employee Pay ID Count"
    FROM RAW.BI_FACTEMPLOYEEPAY
),

dupe_filter AS (
    SELECT *
    FROM source_data
    WHERE "Fact Employee Pay ID Count" = 1
)

SELECT *
FROM dupe_filter
WHERE "Void" <> TRUE