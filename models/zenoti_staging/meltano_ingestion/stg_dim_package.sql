{{
    config(
        schema='STAGING'
        ,enabled=true
    )
}}

WITH source_data AS (
    SELECT
		PACKAGEVERSIONID as "Package Version ID"
		,PACKAGEID as "Package ID"
		,PACKAGENAME as "Package Name"
		,PACKAGEDESC as "Package Description"
		,PACKAGECODE as "Package Code"
		,ORGANIZATIONID as "Organization ID"
		,BOOKINGSTARTDATE as "Booking Start Date"
		,BOOKINGENDDATE as "Booking End Date"
		,ALLOWGIFTCERTIFICATES as "Allow Gift Certificates"
		,PACKAGEPRICE as "Package Price"
		,COMISSIONPERCENTAGE as "Commission Percentage"
		,PACKAGETYPE as "Package Type"
		,EXPIRATIONDAYS as "Expiration Days"
		,EXPIRATIONDATE as "Expiration Date"
		,ENDDATE as "End Date"
		,COMISSIONELIGIBLE as "Commission Eligible"
		,COMMISSIONFACTOR as "Commission Factor"
		,PACKAGELENGTH as "Package Length"
		,PACKAGEDISPLAYNAME as "Package Display Name"
		,PACKAGECATALOGPRICE as "Package Catalog Price"
		,CUSTOM as "Custom"
		,ALLOWMEMBERSHIPREDEMPTION as "Allow Membership Redemption"
		,SHOWPRICE as "Show Price"
		,PACKAGECATEGORYID as "Package Category ID"
		,PACKAGECATEGORYNAME as "Package Category Name"
		,PACKAGECATEGORYDESCRIPTION as "Package Category Description"
		,BUSINESSUNITID as "Business Unit ID"
		,BUSINESSUNITNAME as "Business Unit Name"
		,BUSINESSUNITDESCRIPTION as "Business Unit Description"
		,ISCUSTOMTEMPLATE as "Is Custom Template"
		,TEMPLATEPACKAGEVERSIONID as "Template Package Version ID"
		,REDEMPTIONFREQUENCYDAYS as "Redemption Frequency Days"
		,GRACEPERIOD as "Grace Period"
		,VISITS as "Visits"
		,TARGETNAME as "Target Name"
		,TARGETVALUE as "Target Value"
		,CLOSEONTARGETCOMPLETION as "Close On Target Completion"
		,PACKAGEOWNER as "Package Owner"
		,INITIALLYRECOGNIZED as "Initially Recognized Date"
		,SORTORDER as "Sort Order"
		,PACKAGEVALIDITYMODELID as "Package Validity Model ID"
		,ACTIVE as "Active"
		,TARGETTYPE as "Target Type"
		,PACKAGEFREEZECOUNT as "Package Freeze Count"
		,COMMISSIONTYPE as "Commission Type"
		,FLATCOMMISSIONVALUE as "Flat Commission Value"
		,PACKAGEINTERNALCOST as "Package Internal Cost"
		,MINPARTIALAMOUNT as "Minimum Partial Amount"
		,METADESCRIPTION as "Meta Description"
		,METAKEYWORDS as "Meta Keywords"
		,ISOFFERPACKAGE as "Is Offer Package"
		,PREREQQTY as "Prereq Quantity"
		,FREEQTY as "Free Quantity"
		,VOID as "Void"
		,TAGS as "Tags"
		,SHOWINCATALOG as "Show In Catalog"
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
        ,ROW_NUMBER() OVER (PARTITION BY "Package Version ID" ORDER BY "Package Version ID", "ETL Last Updated On" DESC) AS "Package Version ID Count" 
    FROM RAW.BI_DIMPACKAGE
),

dupe_filter AS (
    SELECT *
    FROM source_data
    WHERE "Package Version ID Count" = 1
)

SELECT *
FROM dupe_filter
WHERE "Void" <> TRUE