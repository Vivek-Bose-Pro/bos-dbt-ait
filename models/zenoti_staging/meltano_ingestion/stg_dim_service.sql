{{
    config(
        schema='STAGING'
        ,enabled=true
    )
}}

WITH source_data AS (
    SELECT
		SERVICEID as "Service ID"
		,SERVICENAME as "Service Name"
		,SERVICELENGTH as "Service Length"
		,CATEGORYID as "Category ID"
		,CATEGORYNAME as "Category Name"
		,CATEGORYCODE as "Category Code"
		,PARENTCATEGORYID as "Parent Category ID"
		,PARENTCATEGORYNAME as "Parent Category Name"
		,PARENTCATEGORYCODE as "Parent Category Code"
		,SERVICEDESC as "Service Description"
		,ORGANIZATIONID as "Organization ID"
		,SERVICEINTERNALCOST as "Service Internal Cost"
		,COMISSIONELIGIBLE as "Commission Eligible"
		,RECOVERYTIME as "Recovery Time"
		,COMMISSIONFACTOR as "Commission Factor"
		,SHOWINCATALOG as "Show in Catalog"
		,CATALOGRECOMMENDED as "Catalog Recommended"
		,CATALOGNEW as "Catalog New"
		,SERVICEDISPLAYNAME as "Service Display Name"
		,SERVICECATALOGPRICE as "Service Catalog Price"
		,HASVARIANT as "Has Variant"
		,ISVARIANT as "Is Variant"
		,CODE as "Code"
		,SHOWPRICE as "Show Price"
		,BUSINESSUNITID as "Business Unit ID"
		,FREQUENCY as "Frequency"
		,COMMISSIONTYPE as "Commission Type"
		,FLATCOMMISSIONVALUE as "Flat Commission Value"
		,SERVICENOTES as "Service Notes"
		,ISADDON as "Is Addon"
		,BUSINESSUNITNAME as "Business Unit Name"
		,BUSINESSUNITDESCRIPTION as "Business Unit Description"
		,VOID as "Void"
		,TAGS as "Tags"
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
        ,ROW_NUMBER() OVER (PARTITION BY "Service ID" ORDER BY "Service ID", "ETL Last Updated On" DESC) AS "Service ID Count"
    FROM RAW.BI_DIMSERVICE
),

dupe_filter AS (
    SELECT *
    FROM source_data
    WHERE "Service ID Count" = 1
)

SELECT *
FROM dupe_filter
WHERE "Void" <> TRUE