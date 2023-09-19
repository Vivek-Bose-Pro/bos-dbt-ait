{{
    config(
        schema='STAGING'
        ,enabled=true
    )
}}

WITH source_data AS (
    SELECT
		DISCOUNTID as "Discount ID"
		,DISCOUNTCODE as "Discount Code"
		,ORGANIZATIONID as "Organization ID"
		,DISCOUNTNAME as "Discount Name"
		,DISCOUNTVALUE as "Discount Value"
		,DISCOUNTPERCENTAGE as "Discount Percentage"
		,MONDAY as "Monday"
		,TUESDAY as "Tuesday"
		,WEDNESDAY as "Wednesday"
		,THURSDAY as "Thursday"
		,FRIDAY as "Friday"
		,SATURDAY as "Saturday"
		,SUNDAY as "Sunday"
		,STARTTIME as "Start Time"
		,ENDTIME as "End Time"
		,COMBINESPECIALS as "Combine Specials"
		,DISCOUNTTYPEID as "Discount Type ID"
		,GIFTCERTIFICATES as "Gift Certificates"
		,MINIMUMAMOUNT as "Minimum Amount"
		,ISDEFERRABLE as "Is Deferrable"
		,DEFERRED_EXPIRESON as "Deferred Expiration Date"
		,SERVICELEVELDISCOUNTS as "Service Level Discounts"
		,PACKAGELEVELDISCOUNTS as "Package Level Discounts"
		,MAXIMUMAMOUNT as "Maximum Amount"
		,PRODUCTLEVELDISCOUNTS as "Product Level Discounts"
		,MEMBERSHIPLEVELDISCOUNTS as "Membership Level Discounts"
		,DISCOUNTTYPENAME as "Discount Type Name"
		,VOID as "Void"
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
        ,ROW_NUMBER() OVER (PARTITION BY "Discount ID" ORDER BY "Discount ID", "ETL Last Updated On" DESC) AS "Discount ID Count"
    FROM RAW.BI_DIMDISCOUNT
),

dupe_filter AS (
    SELECT *
    FROM source_data
    WHERE "Discount ID Count" = 1
)

SELECT *
FROM dupe_filter
WHERE "Void" <> TRUE