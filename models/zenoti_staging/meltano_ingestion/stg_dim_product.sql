{{
    config(
        schema='STAGING'
        ,enabled=true
    )
}}

WITH source_data AS (
    SELECT
		BUSINESSUNITID as "Business Unit ID"
		,CATEGORYID as "Category ID"
		,CATEGORYNAME as "Category Name"
		,CATEGORYCODE as "Category Code"
		,PARENTCATEGORYID as "Parent Category ID"
		,PARENTCATEGORYNAME as "Parent Category Name"
		,PARENTCATEGORYCODE as "Parent Category Code"
		,BUSINESSUNITNAME as "Business Unit Name"
		,BUSINESSUNITDESCRIPTION as "Business Unit Description"
		,COMISSIONELIGIBLE as "Commission Eligible"
		,COMMISSIONFACTOR as "Commission Factor"
		,CONSUMMABLE as "Consumable"
		,HASVARIANT as "Has Variant"
		,ISSOULDOUT as "Is Sold Out"
		,LOYALTYELIGIBLE as "Loyalty Eligible"
		,METADESCRIPTION as "Meta Description"
		,METAKEYWORDS as "Meta Keywords"
		,MRP as "MRP"
		,ORGANIZATIONID as "Organization ID"
		,PRODUCTCATALOGPRICE as "Product Catalog Price"
		,PRODUCTCODE as "Product Code"
		,PRODUCTDESC as "Product Description"
		,PRODUCTDISPLAYNAME as "Product Display Name"
		,PRODUCTID as "Product ID"
		,PRODUCTNAME as "Product Name"
		,PRODUCTNEW as "Product New"
		,PRODUCTRECOMMENDED as "Product Recommendations"
		,PRODUCTSORTORDER as "Product Sort Order"
		,RETAIL as "Retail"
		,TRANSFERPRICE as "Transfer Price"
		,VOLUMEPERITEM as "Volume Per Item"
		,VOLUMETYPENAME as "Volume Type Name"
		,VOID as "Void"
		,TAGS as "Tags"
		,ETLLASTUPDATEDON as "ETL Last Updated On"
		,ETLLASTUPDATEDBY as "ETL Last Updated By"
		,PRODUCTCOLORNAME as "Product Color Name"
		,PRODUCTSIZENAME as "Product Size Name"
		,BRANDID as "Brand ID"
		,BRANDCODE as "Brand Code"
		,BRANDNAME as "Brand Name"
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
        ,ROW_NUMBER() OVER (PARTITION BY "Product ID" ORDER BY "Product ID", "ETL Last Updated On" DESC) AS "Product ID Count" 
    FROM RAW.BI_DIMPRODUCT
),

dupe_filter AS (
    SELECT *
    FROM source_data
    WHERE "Product ID Count" = 1
)

SELECT *
FROM dupe_filter
WHERE "Void" <> TRUE