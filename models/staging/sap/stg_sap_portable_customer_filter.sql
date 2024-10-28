{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
	"SAP Id"
	,"Account Name" 
    FROM BOS_DB.RAW.SAP_PORTABLE_CUSTOMER_FILTER
)

SELECT *
FROM source