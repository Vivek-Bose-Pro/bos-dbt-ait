WITH "Center" AS (
    SELECT *
    FROM {{ref('stg_dim_center')}}
)

SELECT *
FROM "Center"
ORDER BY "Center ID"