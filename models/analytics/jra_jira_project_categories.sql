{{ config(enabled=true) }}

WITH source AS (
    SELECT *
    FROM {{ref('stg_jra_jira_project_categories')}}
)

SELECT *
FROM source