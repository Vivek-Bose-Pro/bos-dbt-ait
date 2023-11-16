{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_team_memberships')}}
)

SELECT *
FROM source