{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_language_locale')}}
)

SELECT *
FROM source