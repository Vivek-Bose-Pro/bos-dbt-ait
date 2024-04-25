{{config(enabled=true)}}

WITH source AS (
    SELECT 
        a."Account"
        ,a."Accounting Book"
        ,a."Amount"
        ,a."Amount Linked"
        ,a."Amount Paid"
        ,a."Amount Unpaid"
        ,a."Credit"
        ,a."Debit"
        ,a."Exchange Rate"
        ,a."Last Modified Date"
        ,a."Line Last Modified Date"
        ,a."Net Amount"
        ,a."Overhead Parent Item"
        ,a."Payment Amount Unused"
        ,a."Payment Amount Used"
        ,a."Posting"
        ,t."Posting Period"
        ,a."PreCog Delta Key"
        ,a."PreCog Delta Version"
        ,a."Processed By Revenue Commit"
        ,l."Subsidiary"
        ,a."Transaction"
        ,a."Transaction Accounting Line PreCog Key"
        ,a."Transaction Line"
        ,e."Current Rate"
        ,e."Average Rate"
    FROM {{ ref('stg_ns_ad_transaction_accounting_line') }} a
    LEFT JOIN {{ ref('ns_ad_fact_transaction') }} t
     ON a."Transaction" = t."Precog Delta Key Transaction"
    LEFT JOIN {{ ref('ns_ad_fact_transaction_line') }} l
    ON  a."Transaction Accounting Line PreCog Key" = l."Transaction Accounting Line PreCog Key"
    LEFT JOIN {{ ref('ns_ad_dim_exchange_rate') }} e
    ON l."Subsidiary" = e."From Subsidiary"
     AND t."Posting Period" = e."Posting Period"
)

SELECT *
FROM source
GROUP BY ALL