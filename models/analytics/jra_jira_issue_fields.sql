{{ config(enabled=true) }}

WITH source AS (
    SELECT *
    FROM {{ref('stg_jra_jira_issue_fields')}}
)

SELECT *
FROM source