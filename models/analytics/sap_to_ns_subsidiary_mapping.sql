{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_sap_to_ns_subsidiary_mapping')}}
)

SELECT *
FROM source