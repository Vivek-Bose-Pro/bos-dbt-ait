WITH "Membership User Redemptions" AS (
    SELECT *
    FROM {{ref("stg_fact_membership_user_redemptions")}}
)

SELECT *
FROM "Membership User Redemptions"
ORDER BY "Fact Segment ID"