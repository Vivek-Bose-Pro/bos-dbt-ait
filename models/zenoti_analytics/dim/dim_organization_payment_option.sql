WITH "Organization Payment Option" AS (
    SELECT * 
    FROM {{ref('stg_dim_organization_payment_option')}}
)

SELECT *
FROM "Organization Payment Option"
ORDER BY "Organization Payment Option ID"