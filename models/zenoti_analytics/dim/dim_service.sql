WITH "Service" AS (
    SELECT * 
    FROM {{ref('stg_dim_service')}}
)

SELECT *
FROM "Service"
ORDER BY "Service ID"