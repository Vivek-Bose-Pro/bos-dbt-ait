{{config(enabled=true)}}

WITH source AS (
SELECT
*
FROM {{ ref('stg_customers_dynamics') }}

UNION 

SELECT
* 
FROM {{ ref('stg_customers_all_erp') }}
)

SELECT *
FROM source


