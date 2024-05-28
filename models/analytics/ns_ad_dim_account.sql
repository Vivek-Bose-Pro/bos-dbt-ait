{{config(enabled=true)}}

WITH source AS (
    SELECT 
        a."Account Precog Key"
        ,a."Account Search Display Name Account"
        ,a."Account Search Display Name Copy Account"
        ,a."Account Number Account"
        ,a."Account Type Account"
        ,a."Cash Flow Rate Account"
        ,a."Currency Account"
        ,a."Custrecord Fam Account Showin Fixed Asset Account"
        ,a."Description Account"
        ,a."Display Name With Hierarchy Account"
        ,a."Eliminate Account"
        ,a."External ID Account"
        ,a."Full Name Account"
        ,a."General Rate Account"
        ,a."ID Account"
        ,a."Include Children Account"
        ,a."Inventory Account"
        ,a."Is Inactive Account"
        ,a."Is Summary Account"
        ,a."Last Modified Date Account"
        ,CASE 
            WHEN a."Parent Account" IS NULL THEN a."Account Precog Key"
            ELSE a."Parent Account"
            END
            AS "Parent Account"
        ,CASE
            WHEN p."Account Search Display Name Account" IS NULL THEN  a."Account Search Display Name Account" 
            ELSE p."Account Search Display Name Account"
            END
            AS "Parent Search Display Name Account"
        ,a."Precog Delta Key Account"
        ,a."Precog Delta Version Account"
        ,a."Reconcile With Matching Account"
        ,a."Reval Account"
        ,a."Sspecacct Account"
        ,a."Subsidiary Account"
    FROM {{ ref('stg_ns_ad_account') }} a
    LEFT JOIN {{ ref('stg_ns_ad_account') }} p
    ON a."Parent Account" = p."Account Precog Key"
)

SELECT *
FROM source
ORDER BY "Parent Account" ASC

