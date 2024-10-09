{{config(enabled=true)}}

WITH source AS (
SELECT
*
FROM {{ ref('stg_sap_sales') }}

UNION 

SELECT
*
FROM {{ ref('stg_netsuite_sales') }}
)

SELECT *
FROM source


