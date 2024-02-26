{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_classification_subsidiary_list') }}
)

SELECT *
FROM source