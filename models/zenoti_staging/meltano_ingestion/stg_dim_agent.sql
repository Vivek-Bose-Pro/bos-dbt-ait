{{
    config(
        schema='STAGING'
        ,enabled=true
    )
}}

WITH source_data AS (
    SELECT
		AGENTID as "Agent ID"
		,NAME as "Name"
		,VOID as "Void"
		,CREATEDBY as "Created By"
		,CREATEDON as "Create On"
		,EMAIL as "Email"
		,ADDRESS1 as "Address Line 1"
		,ADDRESS2 as "Address Line 2"
		,CITY as "City"
		,ZIPCODE as "ZIP Code"
		,STATEOTHER as "State Other"
		,PHONE as "Phone"
		,COMMISSIONFACTOR as "Commission Factor"
		,ACCRUELOYALTYPOINTSONPAYMENT as "Accrue Loyalty Points On Payment"
		,COLLECTADDITIONALDATA as "Collect Additional Data"
		,CONSIDERINFINANCIALS as "Consider In Financials"
		,CONSIDERINROYALTY as "Consider In Royalty"
		,SHOWINPOS as "Show in Point Of Sale"
		,ORGANIZATIONID as "Organization ID"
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
        ,ROW_NUMBER() OVER (PARTITION BY "Agent ID" ORDER BY "Agent ID", "ETL Last Updated On" DESC) AS "Agent ID Count"
    FROM RAW.BI_DIMAGENT
),

dupe_filter AS (
    SELECT *
    FROM source_data
    WHERE "Agent ID Count" = 1
)

SELECT *
FROM dupe_filter
WHERE "Void" <> TRUE