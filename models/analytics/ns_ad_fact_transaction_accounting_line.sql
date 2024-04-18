{{config(enabled=true)}}

WITH source AS (
    SELECT 
        "Account"
        ,"Accounting Book"
        ,"Amount"
        ,"Amount Linked"
        ,"Amount Paid"
        ,"Amount Unpaid"
        ,"Credit"
        ,"Debit"
        ,"Exchange Rate"
        ,"Last Modified Date"
        ,"Line Last Modified Date"
        ,"Net Amount"
        ,"Overhead Parent Item"
        ,"Payment Amount Unused"
        ,"Payment Amount Used"
        ,"Posting"
        ,"PreCog Delta Key"
        ,"PreCog Delta Version"
        ,"Processed By Revenue Commit"
        ,"Transaction"
        ,"Transaction Accounting Line PreCog Key"
        ,"Transaction Line"
    FROM {{ ref('stg_ns_ad_transaction_accounting_line') }}
)

SELECT *
FROM source