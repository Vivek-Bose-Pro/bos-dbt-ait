WITH "User" AS (
    SELECT 
        *
        ,CONCAT("First Name",' ',"Last Name") AS "Full Name"
    FROM {{ref('stg_dim_user')}}
)

SELECT *
FROM "User"
ORDER BY "User ID"