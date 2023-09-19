WITH "Status" AS (
    SELECT *
    FROM {{ref('stg_dim_status')}}
)

SELECT *
FROM "Status"
ORDER BY "Status ID"