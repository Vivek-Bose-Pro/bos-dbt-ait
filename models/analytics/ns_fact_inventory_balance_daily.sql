{{config(enabled=true)}}

WITH source AS (
    SELECT 
        *
        ,CASE 
            WHEN "ETL Load Timestamp" = MAX("ETL Load Timestamp") OVER () THEN TRUE
            ELSE FALSE
        END AS "Latest Version"
    FROM {{ ref('stg_ns_inventory_balance_daily') }}
)

SELECT *
FROM source
GROUP BY ALL
ORDER BY "ETL Load Timestamp" DESC, "Item ID"
