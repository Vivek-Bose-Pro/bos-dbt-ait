{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ ref('stg_ns_ad_custom_list_integration_statuses') }}
)

SELECT *
FROM source