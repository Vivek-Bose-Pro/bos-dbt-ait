WITH "Items" AS (
    SELECT *
    FROM {{ref('stg_dim_items')}}
)

SELECT *
FROM "Items"
ORDER BY "Item ID"