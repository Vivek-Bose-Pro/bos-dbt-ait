{{ config(enabled=true) }}

WITH source AS (
    SELECT *
    FROM {{ref('stg_jra_project_categories')}}
)

SELECT *
FROM source