{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_quote_details')}}
)

SELECT *
FROM source