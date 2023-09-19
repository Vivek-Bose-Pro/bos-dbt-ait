WITH "Guests" AS (
    SELECT *
    FROM {{ref('dim_user')}}
    WHERE ("User Type Name" = 'Guest') OR ("User Type Name" = 'Internal Guest')
)

SELECT *
FROM "Guests"