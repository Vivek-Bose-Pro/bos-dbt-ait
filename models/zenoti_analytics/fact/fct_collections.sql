{{ config(
  enabled=true
) }}

WITH "Collections" AS (
    SELECT 
        *
        ,CASE
            WHEN "Item Type Value" = 0 THEN 1
            WHEN "Item Type Value" = 2 THEN 2
            WHEN "Item Type Value" = 3 THEN 3
            WHEN "Item Type Value" = 4 THEN 4
            WHEN "Item Type Value" = 5 THEN 5
            WHEN "Item Type Value" = 6 THEN 6
            WHEN "Item Type Value" = 11 THEN 7
            WHEN "Item Type Value" = -90 THEN 8
            WHEN "Item Type Value" = -92 THEN 9
            WHEN "Item Type Value" = -93 THEN 10
            WHEN "Item Type Value" = -94 THEN 11
            WHEN "Item Type Value" = -95 THEN 12
            WHEN "Item Type Value" = -96 THEN 13
            WHEN "Item Type Value" = 8 THEN 14
            WHEN "Item Type Value" = 13 THEN 15
            WHEN "Item Type Value" = 55 THEN 16
            WHEN "Item Type Value" = -911 THEN 17
            ELSE NULL
        END AS "Item Type ID"
    FROM {{ref('stg_fact_collections')}}
)

SELECT *
FROM "Collections"
ORDER BY "Fact Collection ID"