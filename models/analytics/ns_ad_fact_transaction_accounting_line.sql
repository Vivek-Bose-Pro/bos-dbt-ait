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
        ,a."PreCog Delta Key"
        ,a."PreCog Delta Version"
        ,a."Processed By Revenue Commit"
        ,a."Transaction"
        ,CONCAT(a."Transaction",'.',a."Transaction Line") AS "Transaction.Transaction Line"
        ,a."Transaction Accounting Line PreCog Key"
        ,a."Transaction Line"
    FROM {{ ref('stg_ns_ad_transaction_accounting_line') }} a
)

SELECT *
FROM source
GROUP BY ALL