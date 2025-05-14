{{config(enabled=false)}}

WITH source_1 AS (
    SELECT 
        *
        ,ROW_NUMBER() OVER (PARTITION BY "Payment Terms ID" ORDER BY "Last Modified Date" DESC) AS "Row Number"
    FROM {{ref('ns_ad_dim_customer')}}
)

,source_2 AS (
    SELECT 
        *
        ,ROW_NUMBER() OVER (PARTITION BY "Terms Internal ID" ORDER BY "Last Modified Date" DESC) AS "Row Number"
    FROM {{ref('ns_fact_transactions')}}
)

,term_filter_source_1 AS (
    SELECT
        "Payment Terms ID" AS "Terms Internal ID"
        ,"Payment Terms" AS "Terms Name"
    FROM source_1
    WHERE "Row Number" = 1
)

,term_filter_source_2 AS (
     SELECT
        "Terms Internal ID"
        ,"Terms Name"
    FROM source_2
    WHERE "Row Number" = 1
)

,term_filter_join AS (
    SELECT 
        "Terms Internal ID"
        ,"Terms Name"
    FROM term_filter_source_1

    UNION

    SELECT 
        "Terms Internal ID"
        ,"Terms Name"
    FROM term_filter_source_2
)

SELECT *
FROM term_filter_join
WHERE "Terms Internal ID" IS NOT NULL
ORDER BY "Terms Internal ID" ASC