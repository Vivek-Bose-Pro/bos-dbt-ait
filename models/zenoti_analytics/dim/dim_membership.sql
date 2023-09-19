WITH "Membership" AS (
    SELECT *
    FROM {{ref('stg_dim_membership')}}
)

SELECT *
FROM "Membership"
ORDER BY "Membership Version ID"