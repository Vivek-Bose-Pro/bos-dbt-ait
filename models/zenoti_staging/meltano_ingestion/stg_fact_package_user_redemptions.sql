{{
    config(
        schema='STAGING'
        ,enabled=true
    )
}}

WITH source_data AS (
    SELECT
		FACTSEGMENTID as "Fact Segment ID"
		,CENTERID as "Center ID"
		,USERID as "User ID"
		,SALEBYID as "Sale By ID"
		,CLOSEDBY as "Closed By ID"
		,CREATEDBY as "Created By ID"
		,ITEMTYPE as "Item Type ID"
		,ITEMID as "Item ID"
		,PRODUCTID as "Product ID"
		,SERVICEID as "Service ID"
		,CLASSGUID as "Class GUID"
		,PACKAGEVERSIONID as "Package Version ID"
		,PACKAGEUSERID as "Package User ID"
		,QUANTITY as "Quantity"
		,QUANTITYREDEEMED as "Quantity Redeemed"
		,SALEPRICE as "Sale Price"
		,FINALSALEPRICE as "Final Sale Price"
		,PACKAGEPAYMENTAMOUNT as "Package Payment Amount"
		,PAYMENTMODENUMBER as "Payment Mode Number"
		,PAYMENTDATETIMEINCENTER as "Payment Date Time"
		,PAYMENTDATEINCENTER as "Payment Date"
		,SALEDATETIMEINCENTER as "Sale Date Time"
		,SALEDATEINCENTER as "Sale Date"
		,CLOSEDDATETIMEINCENTER as "Closed Date Time"
		,CLOSEDDATEINCENTER as "Closed Date"
		,CREATEDDATETIMEINCENTER as "Created Date Time"
		,CREATEDDATEINCENTER as "Created Date"
		,PACKAGEITEMPRICE as "Package Item Price"
		,ITEMPAYMENTAMOUNT as "Item Payment Amount"
		,ITEMSALEPRICE as "Item Sale Price"
		,ITEMFINALSALEPRICE as "Item Final Sale Price"
		,INVOICEID as "Invoice ID"
		,INVOICEITEMID as "Invoice Item ID"
		,INVOICESTATUS as "Invoice Status"
		,TRANSACTIONID as "Transaction ID"
		,PAYMENTOPTIONTYPE as "Payment Option Type"
		,PAYMENTTYPE as "Payment Type"
		,INVOICE_NO as "Invoice Number"
		,MINIMUMREDEMPTIONDATE as "Minimum Redemption Date"
		,MAXIMUMREDEMPTIONDATE as "Maximum Redemption Date"
		,ETLCREATEDBY as "ETL Created By"
		,ETLCREATEDDATE as "ETL Created Date"
		,VOID as "Void"
		,PODNAME as "Pod Name"
		,REDEMPTIONDATE as "Redemption Date"
		,REDEEMEDINVOICEITEMID as "Redeemed Invoice Item ID"
		,REDEMPTIONAMOUNT as "Redemption Amount"
		,ITEMSALEBYID as "Item Sales By ID"
		,ITEMDISCOUNT as "Item Discount"
		,ROOMID as "Room ID"
		,THERAPISTID as "Therapist ID"
		,PAYMENTCOLLECTIONCENTERID as "Payment Collection Center ID"
		,ITEMSALECENTERID as "Item Sale Center ID"
		,ITEMREDEMPTIONCENTERID as "Item Redemption Center ID"
		,REFUNDINVOICEID as "Refund Invoice ID"
		,REFUNDINVOICEITEMID as "Refund Invoice Item ID"
		,TOTALREFUNDVALUE as "Total Refund Value"
		,UNITITEMDISCOUNT as "Unit Item Discount"
		,ITEMLISTPRICE as "Item List Price"
		,UNITITEMTYPE as "Unit Item Type"
		,PRODUCTCATEGORYNAME as "Product Category Name"
		,PRODUCTCATEGORYCODE as "Product Category Code"
		,PRODUCTPARENTCATEGORYNAME as "Product Parent Category Name"
		,PRODUCTPARENTCATEGORYCODE as "Product Parent Category Code"
		,PRODUCTTAGNAME as "Product Tag Name"
		,SERVICECATEGORYNAME as "Service Category Name"
		,SERVICECATEGORYCODE as "Service Category Code"
		,SERVICEPARENTCATEGORYNAME as "Service Parent Category Name"
		,SERVICEPARENTCATEGORYCODE as "Service Parent Category Code"
		,SERVICETAGNAME as "Service Tag Name"
		,APPROVALNUMBER as "Approval Number"
		,CREDITCARDLASTFOURDIGITS as "Credit Card Last Four Digits"
		,CLASSCATEGORYNAME as "Class Category Name"
		,CLASSCATEGORYCODE as "Class Category Code"
		,CLASSPARENTCATEGORYNAME as "Class Parent Category Name"
		,CLASSPARENTCATEGORYCODE as "Class Parent Category Code"
		,CLASSTAGNAME as "Class Tag Name"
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
        ,ROW_NUMBER() OVER (PARTITION BY "Fact Segment ID" ORDER BY "Fact Segment ID", "ETL Created Date" DESC) AS "Fact Segment ID Count"
    FROM RAW.BI_FACTPACKAGEUSERREDEMPTIONS
),

dupe_filter AS (
    SELECT *
    FROM source_data
    WHERE "Fact Segment ID Count" = 1
)

SELECT *
FROM dupe_filter
WHERE "Void" <> TRUE