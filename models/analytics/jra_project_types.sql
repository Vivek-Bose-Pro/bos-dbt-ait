{{ config(enabled=true) }}

WITH source AS (
    SELECT *
    FROM {{ref('stg_jra_project_types')}}
)

SELECT *
FROM source