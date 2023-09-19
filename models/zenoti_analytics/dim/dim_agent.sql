WITH "Agent" AS (
    SELECT
        "Agent ID"
		,"Name"
		,"Void"
		,"Created By"
		,"Create On"
		,"Email"
		,"Address Line 1"
		,"Address Line 2"
		,"City"
		,"ZIP Code"
		,"State Other"
		,"Phone"
		,"Commission Factor"
		,"Accrue Loyalty Points On Payment"
		,"Collect Additional Data"
		,CASE
            WHEN "Consider In Financials" = 1 THEN 'True'
            WHEN "Consider In Financials" = 0 THEN 'False'
            ELSE 'NA'
        END AS "Consider In Financials"
		,"Consider In Royalty"
		,"Show in Point Of Sale"
		,"Organization ID"
		,"ETL Last Updated On"
		,"ETL Last Updated By"
		,"Pod Name"
        ,"SDC File Name"
        ,"SDC Line Number"
        ,"SDC Last Modified"
        ,"SDC Extracted At"
        ,"SDC Received At"
        ,"SDC Batched At"
        ,"SDC Deleted At"
        ,"SDC Sequence"
        ,"SDC Table Version"
    FROM {{ref("stg_dim_agent")}}
)

SELECT *
FROM "Agent"
ORDER BY "Agent ID"