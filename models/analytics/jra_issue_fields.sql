{{ config(enabled=true) }}

WITH source AS (
    SELECT *
    FROM {{ref('stg_jra_issue_fields')}}
)

SELECT *
FROM source