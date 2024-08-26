{{ config(enabled=true) }}

WITH source AS (
    SELECT *
    FROM {{ref('stg_jra_issue_custom_fields')}}
)

SELECT *
FROM source