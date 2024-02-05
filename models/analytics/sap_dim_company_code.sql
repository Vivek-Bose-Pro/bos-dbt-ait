{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_sap_dim_company_code') }}
)

SELECT *
FROM source