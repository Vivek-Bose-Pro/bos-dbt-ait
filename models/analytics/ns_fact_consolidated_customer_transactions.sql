{{config(enabled=true)}}

WITH source AS (
    SELECT 
        'Customer_Deposit' AS "Source"
        ,"Customer Deposit Internal ID" AS "Internal ID"
        ,"Account Internal ID"
        ,"Account Name"
        ,null AS "Applied"
        ,"Autocash Assertion"
        ,"Created Date"
        ,"Currency Internal ID"
        ,"Currency Name 1"
        ,"Currency Name 2"
        ,"Customer Internal ID"
        ,"Customer Name"
        ,"Exchange Rate"
        ,"For Electronic Bank Payment (Direct Debit)"
        ,"Last Modified Date"
        ,"Memo"
        ,"Payment"
        ,null AS "Pending"
        ,"Posting Period Internal ID"
        ,"Posting Period Name"
        ,"Sales Order Internal ID"
        ,"Sales Order Name"
        ,"Status"
        ,"Subsidiary Internal ID"
        ,"Subsidiary Name"
        ,"3D Status Code"
        ,"Transaction Date"
        ,"Transaction ID"
        ,null AS "Unapplied"
    FROM {{ ref('stg_ns_customer_deposit') }}

    UNION ALL

        SELECT
        'Customer_Payment' AS "Source" 
        ,"Customer Payments Internal ID" AS "Internal ID"
        ,"Account Internal ID"
        ,"Account Name"
        ,"Applied"
        ,"Autocash Assertion"
        ,"Created Date"
        ,"Currency Internal ID"
        ,"Currency Name 1"
        ,"Currency Name 2"
        ,"Customer Internal ID"
        ,"Customer Name"
        ,"Exchange Rate"
        ,"For Electronic Bank Payment (Direct Debit)"
        ,"Last Modified Date"
        ,"Memo"
        ,"Payment"
        ,"Pending"
        ,"Posting Period Internal ID"
        ,"Posting Period Name"
        ,null AS "Sales Order Internal ID"
        ,null AS "Sales Order Name"
        ,"Status"
        ,"Subsidiary Internal ID"
        ,"Subsidiary Name"
        ,"3D Status Code"
        ,"Transaction Date"
        ,"Transaction ID"
        ,"Unapplied"
    FROM {{ ref('stg_ns_customer_payment') }}
)

SELECT *
FROM source