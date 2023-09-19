{{
    config(
        schema='STAGING'
        ,enabled=true
    )
}}

WITH source_data AS (
    SELECT
		FACTCOLLECTIONID as "Fact Collection ID"
		,CENTERID as "Center ID"
		,SALECENTERID as "Sale Center ID"
		,USERID as "User ID"
		,ITEMTYPE as "Item Type Value"
		,ITEMID as "Item ID"
		,INVOICE_NO as "Invoice Number"
		,PAYMENT_NO as "Payment Number"
		,RECEIPT_NO as "Receipt Number"
		,INVOICEID as "Invoice ID"
		,INVOICEITEMID as "Invoice Item ID"
		,PRODUCTID as "Product ID"
		,SERVICEID as "Service ID"
		,PACKAGEVERSIONID as "Package Version ID"
		,GIFTCARDID as "Gift Card ID"
		,MEMBERSHIPVERSIONID as "Membership Version ID"
		,PAIDBYMEMBERSHIPUSERID as "Paid By Membership User ID"
		,PAIDBYAGENTID as "Paid By Agent ID"
		,PAIDBYPPCGCUSERID as "Paid By PPCGC User ID"
		,PAYMENTMODENUMBER as "Payment Mode Number"
		,ORGPAYMENTOPTIONID as "Organization Payment Option ID"
		,SALEBYID as "Sale By ID"
		,INVOICESTATUS as "Invoice Status"
		,CLOSEDBY as "Closed By"
		,CREATEDBY as "Created By"
		,SALEDATETIMEINCENTER as "Sale Date Time"
		,SALEDATEINCENTER as "Sale Date"
		,CREATEDDATETIMEINCENTER as "Created Date Time"
		,CREATEDDATEINCENTER as "Date Created"
		,CLOSEDDATETIMEINCENTER as "Closed Date Time"
		,CLOSEDDATEINCENTER as "Closed Date"
		,PAYMENTDATETIMEINCENTER as "Payment Date Time"
		,PAYMENTDATEINCENTER as "Payment Date"
		,AMOUNT as "Amount"
		,ADJUSTEDAMOUNT as "Adjusted Amount"
		,AMOUNTTYPE as "Amount Type"
		,PAYMENTTYPE as "Payment Type"
		,TRANSACTIONID as "Transaction ID"
		,INVOICESOURCE as "Invoice Source"
		,APPOINTMENTID as "Appointment ID"
		,APPGROUPID as "Application Group ID"
		,ETLCREATEDBY as "ETL Created By"
		,ETLCREATEDDATE as "ETL Created Date"
		,VOID as "Void"
		,PODNAME as "Pod Name"
		,PAYMENTMODEDATA as "Payment Mode Data"
		,PAYMENTOPTIONTYPE as "Payment Option Type"
		,CCTRANSACTIONFEE as "Credit Card Transaction Fee"
		,AMOUNTBYPAYMENT as "Amount By Payment"
		,APPROVALNUMBER as "Approval Number"
		,CREDITCARDLASTFOURDIGITS as "Credit Card Last Four Digits"
		,DISPUTEAMOUNT as "Dispute Amount"
		,DISPUTEREASON as "Dispute Reason"
		,DISPUTESTATUS as "Dispute Status"
		,DISPUTEDATETIME as "Dispute Date Time"
		,DISPUTEDATE as "Dispute Date"
		,CHARGEDBACKAMOUNT as "Charged Back Amount"
		,DISPUTEFEE as "Dispute Fee"
		,RESPONDBYDATETIME as "Respond By Date Time"
		,RESPONDBYDATE as "Response By Date"
		,CCTRANSACTIONID as "Credit Card Transaction ID"
		,ORGANIZATIONID as "Organization ID"
        ,_SDC_FILE_NAME as "SDC File Name"
        ,_SDC_LINE_NUMBER as "SDC Line Number"
        ,_SDC_LAST_MODIFIED as "SDC Last Modified"
        ,_SDC_EXTRACTED_AT as "SDC Extracted At"
        ,_SDC_RECEIVED_AT as "SDC Received At"
        ,_SDC_BATCHED_AT as "SDC Batched At"
        ,_SDC_DELETED_AT as "SDC Deleted At"
        ,_SDC_SEQUENCE as "SDC Sequence"
        ,_SDC_TABLE_VERSION as "SDC Table Version"
        ,ROW_NUMBER() OVER (PARTITION BY "Fact Collection ID" ORDER BY "Fact Collection ID", "ETL Created Date" DESC) AS "Fact Collection ID Count"
    FROM RAW.BI_FACTCOLLECTIONS
),

dupe_filter AS (
    SELECT *
    FROM source_data
    WHERE "Fact Collection ID Count" = 1
)

SELECT *
FROM dupe_filter
WHERE "Void" <> TRUE