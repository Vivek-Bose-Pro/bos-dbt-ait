WITH "Product" AS (
    SELECT *
    FROM {{ref('stg_dim_product')}}
)

SELECT *
FROM "Product"
ORDER BY "Product ID"