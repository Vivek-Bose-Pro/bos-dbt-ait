{{
    config(
        schema='STAGING'
        ,enabled=true
    )
}}

WITH source_data AS (
    SELECT
		ORGANIZATIONID as "Organization ID"
		,PAYMENTOPTIONTYPE as "Payment Option Type"
		,PAYMENTTYPE as "Payment Type"
		,ORGAPAYMENTOPTIONID as "Organization Payment Option ID"
		,PAYMENTTYPEDISPLAYNAME as "Payment Type Display Name"
		,VOID as "Void"
		,PAYMENTOPTIONTYPEINTID as "Payment Option Type ID"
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
        ,ROW_NUMBER() OVER (PARTITION BY "Organization Payment Option ID" ORDER BY "Organization Payment Option ID", "ETL Last Updated On" DESC) AS "Organization Payment Option ID Count"
    FROM RAW.BI_DIMORGPAYMENTOPTION
),

dupe_filter AS (
    SELECT *
    FROM source_data
    WHERE "Organization Payment Option ID Count" = 1
)

SELECT *
FROM dupe_filter
WHERE "Void" <> TRUE