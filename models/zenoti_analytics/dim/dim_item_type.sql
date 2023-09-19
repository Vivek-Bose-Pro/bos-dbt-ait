WITH "Item Type" AS (
    SELECT *
    FROM {{ref('stg_dim_item_type')}}
)

SELECT *
FROM "Item Type"
ORDER BY "Item Type ID"