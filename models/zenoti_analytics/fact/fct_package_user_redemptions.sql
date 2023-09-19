WITH "Package User Redemptions" AS (
    SELECT *
    FROM {{ref('stg_fact_package_user_redemptions')}}
)

SELECT *
FROM "Package User Redemptions"
ORDER BY "Fact Segment ID"