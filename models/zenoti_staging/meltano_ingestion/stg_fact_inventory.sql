{{
    config(
        schema='STAGING'
        ,enabled=true
    )
}}

WITH source_data AS (
    SELECT
		FACTINVENTORYPK as "Fact Inventory ID"
		,POID as "Purchase Order ID"
		,ORGPONUMBER as "Organization Purchase Order Number"
		,PONUMBER as "Purchase Order Number"
		,ACTIONTYPE as "Action Type"
		,ACTIONDATE as "Action Date"
		,ORDERRAISEDDATE as "Order Raised Date"
		,INTRANSITDATE as "In-Transit Date"
		,ITEMDELIVEREDDT as "Item Delivered Date"
		,CENTERID as "Center ID"
		,TRANSFERREDFROM as "Transferred From"
		,ORDERTYPE as "Order Type"
		,VENDORID as "Vendor ID"
		,PRODUCTID as "Product ID"
		,VOLUMETYPENAME as "Volume Type Name"
		,VOLUMEPERITEM as "Volume Per Item"
		,PRODUCTTYPE as "Product Type"
		,ORDEREDQUANTITY as "Ordered Quantity"
		,ACTIONQUANTITY as "Action Quantity"
		,DELIVEREDPRICEPU as "Delivered Price Per Unit"
		,ITEMTAX as "Item Tax"
		,ITEMDISCOUNT as "Item Discount"
		,ITEMSHIPPINGCOST as "Item Shipping Cost"
		,COGS as "COGS"
		,COGSWITHTAX as "COGS With Tax"
		,FIFOCOST as "FIFO Cost"
		,INVENTORYACTIONID as "Inventory Action ID"
		,FIFOSTOCK as "FIFO Stock"
		,CUMULATIVESTOCK as "Cumulative Stock"
		,PERPETUALAVGWITHTAX as "Perpetual Average With Tax"
		,PERPETUALAVG as "Perpetual Average"
		,CUMULATIVECOST as "Cumulative Cost"
		,ETLCREATEDDATE as "ETL Created Date"
		,INVENTORYRECORDTYPE as "Inventory Record Type"
		,BUNDLEVERSIONID as "Bundle Version ID"
		,FIFOCOSTWITHTAX as "FIFO Cost With Tax"
		,CUMULATIVECOSTWITHTAX as "Cumulative Cost With Tax"
		,DELIVEREDPRICEPUWITHTAX as "Delivered Price Per Unit With Tax"
		,ITEMDELIVERYOTHER as "Item Delivery Other"
		,REFUNDINVOICEITEMID as "Refund Invoice Item ID"
		,PODNAME as "Pod Name"
		,VOID as "Void"
		,ORGANIZATIONID as "Organization ID"
		,INVOICENUM as "Invoice Number"
		,ACTIONORGPONUMBER as "Action Organization Purchase Order Number"
		,POCREATIONDATE as "Purchase Order Creation Date"
		,POSTATUS as "Purchase Order Status"
		,RECONCILIATIONDATE as "Reconciliation Date"
        ,_SDC_FILE_NAME as "SDC File Name"
        ,_SDC_LINE_NUMBER as "SDC Line Number"
        ,_SDC_LAST_MODIFIED as "SDC Last Modified"
        ,_SDC_EXTRACTED_AT as "SDC Extracted At"
        ,_SDC_RECEIVED_AT as "SDC Received At"
        ,_SDC_BATCHED_AT as "SDC Batched At"
        ,_SDC_DELETED_AT as "SDC Deleted At"
        ,_SDC_SEQUENCE as "SDC Sequence"
        ,_SDC_TABLE_VERSION as "SDC Table Version"
        ,ROW_NUMBER() OVER (PARTITION BY "Fact Inventory ID" ORDER BY "Fact Inventory ID", "ETL Created Date" DESC) AS "Fact Inventory ID Count"
    FROM RAW.BI_FACTINVENTORY
),

dupe_filter AS (
    SELECT *
    FROM source_data
    WHERE "Fact Inventory ID Count" = 1
)

SELECT *
FROM dupe_filter
WHERE "Void" <> TRUE