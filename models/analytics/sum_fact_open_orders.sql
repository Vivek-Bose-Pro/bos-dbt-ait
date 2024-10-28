{{config(enabled=true)}}

WITH source AS (
SELECT
*
FROM {{ ref('stg_open_orders') }}
)

SELECT *
FROM source


