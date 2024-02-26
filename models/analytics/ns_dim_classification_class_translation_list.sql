{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_classification_class_translation_list') }}
)

SELECT *
FROM source