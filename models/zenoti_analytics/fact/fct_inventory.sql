WITH "Inventory" AS (
    SELECT *
    FROM {{ref("stg_fact_inventory")}}
)

SELECT *
FROM "Inventory"
ORDER BY "Fact Inventory ID"