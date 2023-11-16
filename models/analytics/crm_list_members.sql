{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_list_members')}}
)

SELECT *
FROM source