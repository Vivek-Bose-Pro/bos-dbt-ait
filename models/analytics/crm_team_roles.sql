{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_team_roles')}}
)

SELECT *
FROM source