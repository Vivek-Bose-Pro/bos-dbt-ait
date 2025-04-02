{{ config(enabled=true) }}

WITH source AS (
    SELECT *
    FROM {{ref('stg_jra_jira_groups')}}
)

SELECT *
FROM source