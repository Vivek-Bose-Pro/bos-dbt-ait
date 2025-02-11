{{config(enabled=false,materialized='table',tags=["once_daily"])}}

WITH source AS (
    SELECT
        *
    FROM {{ref('stg_ns_transaction_line_links_daily')}}
)
SELECT *
FROM source