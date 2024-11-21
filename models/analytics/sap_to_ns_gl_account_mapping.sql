{{config(enabled=true)}}

WITH source AS (
    SELECT
        "SAP Account"
        ,"SAP Account Description"
        ,"NetSuite Account"
        --,"NetSuite Account Description"
    FROM {{ref('stg_sap_to_ns_gl_account_mapping')}}
)

,account_description_join AS (
    SELECT 
        tbl1.*
        ,SUBSTRING(tbl2."Account Search Display Name", 7) AS "NetSuite Account Description"
    FROM source tbl1
    LEFT JOIN {{ref('ns_ad_dim_account')}} tbl2 ON tbl1."NetSuite Account" = tbl2."Account Number"
)

SELECT *
FROM account_description_join