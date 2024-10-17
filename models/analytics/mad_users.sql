{{config(enabled=true)}}

WITH source AS (
    SELECT 
        tbl1.*
        ,tbl2."Employee Type"
        ,tbl2."Usage Location"
        ,tbl2."User Type"
    FROM {{ref('stg_mad_users')}} tbl1
    LEFT JOIN {{ref('stg_mad_users_extended')}} tbl2 ON tbl1."ID" = tbl2."ID"
)

SELECT *
FROM source