WITH "Giftcards" AS (
    SELECT *
    FROM {{ref('stg_dim_giftcard')}}
)

SELECT *
FROM "Giftcards"
ORDER BY "Gift Card ID"