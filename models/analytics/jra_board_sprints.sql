{{ config(enabled=true) }}

WITH source AS (
    SELECT *
    FROM {{ref('stg_jra_board_sprints')}}
)

SELECT *
FROM source