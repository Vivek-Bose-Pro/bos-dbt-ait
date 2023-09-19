WITH "Package" AS (
    SELECT *
    FROM {{ref('stg_dim_package')}}
)

SELECT *
FROM "Package"
ORDER BY "Package Version ID"