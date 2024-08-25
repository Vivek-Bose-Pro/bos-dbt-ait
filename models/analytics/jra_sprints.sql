{{ config(enabled=true) }}

WITH source AS (
    SELECT *
    FROM {{ref('')}}
)

SELECT *
FROM source