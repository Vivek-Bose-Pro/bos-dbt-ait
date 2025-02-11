{{config(enabled=false,materialized='table')}}

WITH source AS (
    SELECT
        *
    FROM {{ref('stg_ns_transaction_line_links_daily')}}
    GROUP BY ALL
)

SELECT *
FROM source