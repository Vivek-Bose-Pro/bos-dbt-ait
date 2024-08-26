{{ config(enabled=true) }}

WITH source AS (
    SELECT *
    FROM {{ref('stg_jra_projects_issue_types')}}
)

SELECT *
FROM source