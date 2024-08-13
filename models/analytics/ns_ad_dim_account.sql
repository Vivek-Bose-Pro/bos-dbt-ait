{{config(enabled=true)}}

WITH source AS (
    SELECT 
        a."Account Precog Key"
        ,a."Account Search Display Name"
        ,a."Account Search Display Name Copy"
        ,a."Account Number"
        ,a."Account Type"
        ,a."Cash Flow Rate"
        ,a."Currency"
        ,a."Custrecord Fam Account Showin Fixed Asset"
        ,a."Description"
        ,a."Display Name With Hierarchy"
        ,a."Eliminate"
        ,a."External ID"
        ,a."Full Name"
        ,a."General Rate"
        ,a."ID"
        ,a."Include Children"
        ,a."Inventory"
        ,a."Is Inactive"
        ,a."Is Summary"
        ,a."Last Modified Date"
        ,CASE 
            WHEN a."Parent" IS NULL THEN a."Account Precog Key"
            ELSE a."Parent"
        END AS "Parent"
        ,CASE
            WHEN p."Account Search Display Name" IS NULL THEN  a."Account Search Display Name" 
            ELSE p."Account Search Display Name"
        END AS "Parent Search Display Name"
        ,a."Precog Delta Key"
        ,a."Precog Delta Version"
        ,a."Reconcile With Matching"
        ,a."Reval"
        ,a."Sspecacct"
        ,a."Subsidiary"
    FROM {{ ref('stg_ns_ad_account') }} a
    LEFT JOIN {{ ref('stg_ns_ad_account') }} p ON a."Parent" = p."Account Precog Key"
)

SELECT *
FROM source
ORDER BY "Parent" ASC

