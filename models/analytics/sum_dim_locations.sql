{{config(enabled=true)}}

WITH source AS (
SELECT
*
FROM {{ ref('ns_ad_rpt_locations') }}

UNION 

SELECT
"ID"
,"Location"
,"Planning Location"
,"Location Type"
,CASE
    WHEN "Include In Supply Planning" = 'FALSE' THEN 'No'
    WHEN "Include In Supply Planning" = 'TRUE' THEN 'Yes'
    END AS "Include In Supply Planning"
,"Subsidiary ID"
,"Subsidiary"
,"Status"
FROM {{ ref('sap_csv_locations') }}
)

SELECT *
FROM source


