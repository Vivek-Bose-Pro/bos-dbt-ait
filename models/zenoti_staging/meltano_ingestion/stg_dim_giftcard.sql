{{
    config(
        schema='STAGING'
        ,enabled=true
    )
}}

WITH source_data AS (
    SELECT
		GIFTCARDID as "Gift Card ID"
		,GIFTCARDCODE as "Gift Card Code"
		,GIFTCARDVALUE as "Gift Card Value"
		,CREATIONDATE as "Creation Date"
		,GIFTCARDPURCHASEPRICE as "Gift Card Purchase Price"
		,GIFTCARDVALIDITYDAYS as "Gift Card Validity Days"
		,ORGANIZATIONID as "Organization ID"
		,ISONETIMEUSE as "Is One-Time Use"
		,ISGIFTCARD as "Is Gift Card"
		,TAX as "Tax"
		,CENTERTAXID as "Center Tax ID"
		,EXPIRYDATE as "Expiry Date"
		,COMISSIONELIGIBLE as "Commission Eligible"
		,FREESERVICECOMMISSIONELIGIBLE as "Free Service Commission Eligible"
		,NOTES as "Notes"
		,GIFTTYPEID as "Gift Type ID"
		,RECIPIENTNAME as "Recipient Name"
		,RECIPIENTID as "Recipient ID"
		,AUTHENTICATEDBY as "Authenticated By"
		,GIFTTYPECODE as "Gift Type Code"
		,GIFTTYPENAME as "Gift Type Name"
		,GIFTTYPEDESC as "Gift Type Description"
		,GIFTTYPEFREQUENCY as "Gift Type Frequency"
		,VOID as "Void"
		,ISBONUSGIFTCARD as "Is Gift Card Bonus"
		,PROMOTIONNAME as "Promotion Name"
		,PROMOTIONCODE as "Promotion Code"
		,PROMOTIONDESCRIPTION as "Promotion Description"
		,PRMOTIONRULECRITERIA as "Promotion Rule Criteria"
		,PROMOTIONRULEMINIMUMVALUE as "Promotion Rule Minimum Value"
		,PROMOTIONRULEMAXIMUMVALUE as "Promotion Rule Maximum Value"
		,PROMOTIONRULEBONUSVALUE as "Promotion Rule Bonus Value"
		,TEMPLATENAME as "Template Name"
		,TEMPLATEDESCRIPTION as "Template Description"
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
        ,ROW_NUMBER() OVER (PARTITION BY "Gift Card ID" ORDER BY "Gift Card ID", "ETL Last Updated On" DESC) AS "Gift Card ID Count" 
    FROM RAW.BI_DIMGIFTCARD
),

dupe_filter AS (
    SELECT *
    FROM source_data
    WHERE "Gift Card ID Count" = 1
)

SELECT *
FROM dupe_filter
WHERE "Void" <> TRUE