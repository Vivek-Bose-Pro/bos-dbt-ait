{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_sap_to_ns_subsidiary_planning_region_mapping')}}
)

SELECT *
FROM source