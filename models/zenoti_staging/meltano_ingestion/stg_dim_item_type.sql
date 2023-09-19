{{
    config(
        schema='STAGING'
        ,enabled=true
    )
}}

WITH source_data AS (
    SELECT
		ITEMTYPEID as "Item Type ID"
		,ITEMTYPECODE as "Item Type Code"
		,ITEMTYPEVALUE as "Item Type Value"
		,VOID as "Void"
		,ETLLASTUPDATEDON as "ETL Last Updated On"
		,ETLLASTUPDATEDBY as "ETL Last Updated By"
		,PODNAME as "Pod Name"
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
        ,ROW_NUMBER() OVER (PARTITION BY "Item Type ID" ORDER BY "Item Type ID", "ETL Last Updated On" DESC) AS "Item Type ID Count"
    FROM RAW.BI_DIMITEMTYPE
),

dupe_filter AS (
    SELECT *
    FROM source_data
    WHERE "Item Type ID Count" = 1
)

SELECT *
FROM dupe_filter
WHERE "Void" <> TRUE