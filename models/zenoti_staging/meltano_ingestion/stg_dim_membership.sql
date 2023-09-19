{{
    config(
        schema='STAGING'
        ,enabled=true
    )
}}

WITH source_data AS (
    SELECT
		MEMBERSHIPVERSIONID as "Membership Version ID"
		,MEMBERSHIPNAME as "Membership Name"
		,MEMBERSHIPDAYS as "Membership Duration"
		,SALESTARTDATE as "Sales Start Date"
		,SALEENDDATE as "Sale End Date"
		,MEMBERSHIPCATEGORYNAME as "Membership Category Name"
		,MEMBERSHIPCATEGORYDESCRIPTION as "Membership Category Description"
		,MEMBERSHIPDESC as "Membership Description"
		,CREATIONDATE as "Creation Date"
		,ORGANIZATIONID as "Organization ID"
		,CREDITAMOUNT as "Credit Amount"
		,ACTIVE as "Active"
		,COMISSIONELIGIBLE as "Commission Eligible"
		,MEMBERSHIPID as "Membership ID"
		,ENDDATE as "End Date"
		,CREDITAMOUNTEXPIRATION as "Credit Amount Expiration"
		,NUMGUESTS as "Guests Number"
		,ALLOWGIFTCERTIFICATES as "Allow Gift Certificates"
		,DIFFERENTMEMBERSHIPCODE as "Different Membership Code"
		,COMMISSIONFACTOR as "Commission Factor"
		,INITIALLYRECOGNIZEDAMT as "Initially Recognized Amount"
		,MONTHLYRECOGNIZEDAMT as "Monthly Recognized Amount"
		,RESTRICTPAYMENT as "Restrict Payment"
		,CODE as "Code"
		,NEEDOTPAUTHORIZATION as "Need OTP Authorization"
		,FREESERVICECOMMISSIONELIGIBLE as "Free Service Commission Eligible"
		,DISCOUNTTYPE as "Discount Type"
		,DISPLAYNAME as "Display Name"
		,DISPLAYPRICE as "Display Price"
		,SHOWPRICE as "Show Price"
		,BUSINESSUNITID as "Business Unit ID"
		,SHOWFREQUENCYINWEEKS as "Show Frequency In Weeks"
		,MEMBERSHIPMONTHS as "Membership Months"
		,RECURRINGTYPE as "Recurring Type"
		,CARRYOVERMEMBERS as "Carryover Members"
		,RECURRINGCYCLE as "Recurring Cycle"
		,RECURRINGCYCLETYPE as "Recurring Cycle Type"
		,LOCKCYCLES as "Lock Cycles"
		,PAYMENTTYPE as "Payment Type"
		,STARTVALIDITYATFIRSTREDEMPTION as "Start Validity At First Redemption"
		,VISITFREQUENCYREDEMPTION as "Visit Frequency Redemption"
		,CANBOOK as "Can Book"
		,MEMBERSHIPTYPE as "Membership Type"
		,MEMBERSHIPTYPEDISPLAYVALUE as "Membership Type Display Value"
		,SETUPMEMBERSHIPID as "Setup Membership ID"
		,VOID as "Void"
		,TAGS as "Tag Labels"
		,ETLLASTUPDATEDON as "ETL Last Updated On"
		,ETLLASTUPDATEDBY as "ETL Last Updated By"
		,PODNAME as "Pod Name"
        ,_SDC_FILE_NAME as "SDC File Name"
        ,_SDC_LINE_NUMBER as "SDC Line Number"
        ,_SDC_LAST_MODIFIED as "SDC Last Modified"
        ,_SDC_EXTRACTED_AT as "SDC Extracted At"
        ,_SDC_RECEIVED_AT as "SDC Received At"
        ,_SDC_BATCHED_AT as "SDC Batched At"
        ,_SDC_DELETED_AT as "SDC Deleted At"
        ,_SDC_SEQUENCE as "SDC Sequence"
        ,_SDC_TABLE_VERSION as "SDC Table Version"
        ,ROW_NUMBER() OVER (PARTITION BY "Membership Version ID" ORDER BY "Membership Version ID", "ETL Last Updated On" DESC) AS "Membership Version ID Count" 
    FROM RAW.BI_DIMMEMBERSHIP
),

dupe_filter AS (
    SELECT *
    FROM source_data
    WHERE "Membership Version ID Count" = 1
)

SELECT *
FROM dupe_filter
WHERE "Void" <> TRUE