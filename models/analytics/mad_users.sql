{{config(enabled=true)}}

WITH source AS (
    SELECT 
        tbl1.*
        ,tbl2."Employee Type"
        ,tbl2."Usage Location"
        ,tbl2."User Type"
        ,tbl3."Business Phones" AS "Business Phone"
    FROM {{ref('stg_mad_users')}} tbl1
    LEFT JOIN {{ref('stg_mad_users_custom')}} tbl2 ON tbl1."ID" = tbl2."ID"
    LEFT JOIN {{ref('stg_mad_users_business_phones')}} tbl3 ON tbl1."ID" = tbl3."Users Precog Key"
    LEFT JOIN {{ref('stg_mad_users_custom')}} tbl4 ON tbl1."ID" = tbl4."ID"
)

SELECT *
FROM source