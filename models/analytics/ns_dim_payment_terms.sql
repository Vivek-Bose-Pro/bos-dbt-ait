{{config(enabled=true)}}

WITH source AS (
    SELECT 
        *
        ,ROW_NUMBER() OVER (PARTITION BY "Terms Internal ID" ORDER BY "Last Modified Date" DESC) AS "Row Number"
    FROM {{ref('ns_dim_customer')}}
)

,term_filter AS (
    SELECT *
        --DISTINCT("Terms Internal ID")
        --,"Terms Name"
    FROM (
        SELECT
            "Terms Internal ID"
            ,"Terms Name"
        FROM source
        WHERE "Row Number" = 1
    )
)

SELECT *
FROM term_filter
WHERE "Terms Internal ID" IS NOT NULL
ORDER BY "Terms Internal ID" ASC