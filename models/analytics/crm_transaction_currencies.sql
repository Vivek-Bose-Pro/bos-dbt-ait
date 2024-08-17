{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_transactional_currencies')}}
)

SELECT *
FROM source