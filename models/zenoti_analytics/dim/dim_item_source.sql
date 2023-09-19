WITH "Item Source" AS (
    SELECT *
    FROM {{ref('stg_dim_item_source')}}
)

SELECT *
FROM "Item Source"
ORDER BY "Source Number"