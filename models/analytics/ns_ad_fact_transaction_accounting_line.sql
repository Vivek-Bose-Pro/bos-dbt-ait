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
        --,CASE
        --    WHEN a."PreCog Delta Version" = t."Precog Delta Version Transaction" THEN FALSE 
        --    ELSE TRUE 
        --END AS "Deleted"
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
    LEFT JOIN {{ ref('ns_ad_fact_transaction') }} t ON a."Transaction" = t."Precog Delta Key Transaction"
    GROUP BY ALL
)

,deleted_transaction_line_filtering AS (
    SELECT tbl1.*
    FROM source tbl1
    LEFT JOIN {{ref('ns_fact_transaction_lines_deleted')}} tbl2 ON tbl1."Transaction" = tbl2."Transaction ID"
    LEFT JOIN {{ref('ns_ad_fact_transaction_line')}} AS tbl3 ON tbl1."Transaction" = tbl3."Transaction" AND tbl1."Transaction Line" = tbl3.ID
    WHERE tbl3."Line Sequence Number" <= tbl2."Max Line Sequence Number" OR tbl2."Max Line Sequence Number" IS NULL
)

SELECT *
FROM deleted_transaction_line_filtering
ORDER BY "Transaction", "Transaction Line" ASC