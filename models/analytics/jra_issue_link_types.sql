{{ config(enabled=true) }}

WITH source AS (
    SELECT *
    FROM {{ref('stg_jra_issue_link_types')}}
)

SELECT *
FROM source