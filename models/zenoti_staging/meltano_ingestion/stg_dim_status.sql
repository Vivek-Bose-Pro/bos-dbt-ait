{{
    config(
        schema='STAGING'
        ,enabled=true
    )
}}

WITH source_data AS (
    SELECT
		DIMSTATUSID as "Status ID"
		,STATUSTYPECODE as "Status Type Code"
		,STATUSDISPLAYVALUE as "Status Display Value"
		,STATUSCODE as "Status Code"
		,STATUSVALUE as "Status Value"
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
        ,ROW_NUMBER() OVER (PARTITION BY "Status ID" ORDER BY "Status ID", "ETL Last Updated On" DESC) AS "Status ID Count" 
    FROM RAW.BI_DIMSTATUS
),

dupe_filter AS (
    SELECT *
    FROM source_data
    WHERE "Status ID Count" = 1
)

SELECT *
FROM dupe_filter
WHERE "Void" <> TRUE