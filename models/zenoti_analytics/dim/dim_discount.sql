WITH "Discount" AS (
    SELECT * 
    FROM {{ref('stg_dim_discount')}}
)

SELECT *
FROM "Discount"
ORDER BY "Discount ID"