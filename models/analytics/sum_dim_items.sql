{{config(enabled=false)}}

WITH source AS (
SELECT
*
FROM {{ ref('ns_ad_rpt_items') }}

UNION 

SELECT
*
FROM {{ ref('ns_sap_dim_items') }}
)

SELECT *
FROM source


