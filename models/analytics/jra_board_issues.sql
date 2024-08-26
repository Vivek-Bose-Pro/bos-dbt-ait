{{ config(enabled=true) }}

WITH source AS (
    SELECT *
    FROM {{ref('stg_jra_board_issues')}}
)

SELECT *
FROM source