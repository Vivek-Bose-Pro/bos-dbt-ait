{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_sap_to_ns_department_mapping')}}
)

SELECT *
FROM source