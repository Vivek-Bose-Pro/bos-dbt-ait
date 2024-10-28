{{config(schema='STAGING',enabled=true)}}


SELECT 
       Transactions."ID Transaction"::VARCHAR                              AS "Id",
       Transactions."Transaction ID"                                       AS "Transaction",
       Cast (Transactions."Created Date" AS Date)                          AS "Created On Date",
       Cast (Transactions."Transaction Date" AS Date)                      AS "Transaction Date",
       Least (
            Periods."End Date",
            Greatest (
                 Periods."Start Date",
                 Transactions."Transaction Date"
            )
       )::Date                                                             AS "Posting Date",
       TransactionLines."Subsidiary"                                       AS "Subsidiary Id",
       Coalesce (
          Transactions."Cset Bpro Region",
          Customers."Cseg Bpro Region"
       )                                                                   AS "Planning Region Id",
       Null                                                                AS "Non-Pro Channel",
       Transactions."Transaction Entity"::VARCHAR                          AS "Customer Id",
       Transactions."Employee"                                             AS "Transaction Salesperson Id",
       Transactions."Partner"                                              AS "Transaction Partner Id",
       Coalesce (       
            Transactions."Partner",     
            Transactions."Employee"     
       )                                                                   AS "Transaction Owner Id",
       Coalesce (       
            TransactionLines."Inventory Location",      
            TransactionLines."Inventory Reporting Location"     
       )::VARCHAR                                                          AS "Inventory Location Id",
       Transactions."Other Ref Number"                                     AS "Customer PO Number",
       Transactions."Memo"                                                 AS "Memo",
       Cast (Transactions."Due Date" AS Date)                              AS "Due Date",
       CASE Transactions."Is Reversal"
            WHEN 'T' THEN 'Yes'
            ELSE 'No'
        END                                                                AS "Reversal",            
       Transactions."Reversal"                                             AS "Reversal Id",
       Cast (Transactions."Reversal Date" AS Date)                         AS "Reversal Date",
       CASE Transactions."Voided"
            WHEN 'T' THEN 'Yes'
            ELSE 'No'
        END                                                                AS "Voided",         
       Transactions."Terms Transaction"                                    AS "Payment Terms Id",
       Transactions."Terms Name"                                           AS "Payment Terms",
       Transactions."Last Modified Date"                                   AS "Last Modified Date and Time",
       Transactions."Record Type"                                          AS "Record Type",
       Transactions."Type" || '.' || Transactions."Status"                 AS "Status Key",
       Transactions."Posting Period"                                       AS "Posting Period Id",
       TransactionLines."Created From"                                     AS "Source Transaction Id",
       SourceTransactions."Transaction ID"                                 AS "Source Transaction",
       Transactions."ID Transaction" || '.' || TransactionLines."ID"       AS "Line Key",
       TransactionLines."Line Sequence Number"                             AS "Line Sequence Number",
       CASE 
            WHEN TransactionLines."Is Closed" = 'T' THEN 'Line Closed'
            ELSE '' 
        END                                                                AS "Line Closed Status",
       TransactionLines."Class"                                            AS "Class Id",
       TransactionLines."Accounting Line Type"                             AS "Transaction Line Account Type",
       AccountingLines."Account"                                           AS "Account Id",
       CASE AccountingLines."Posting"                                           
            WHEN 'T' THEN 'Yes' 
            ELSE 'No'
        END                                                                AS "Posting",
       Currencies."Name Currency"                                          AS "Transaction Currency",
       AccountingLines."Exchange Rate"                                     AS "Exchange Rate to Local Currency",
       TransactionLines."Subsidiary" || '.' ||          
            Transactions."Posting Period"                                  AS "Consolidated Rate Key",
       TransactionLines."Item"::VARCHAR                                    AS "Item Id",
       TransactionLines."Item Type"                                        AS "Item Type",
       CASE TransactionLines."Kit Component"                                    
            WHEN 'T' THEN 'Yes'
            ELSE 'No'
        END                                                                AS "Kit Component",
       TransactionLines."Kit Member Of"                                    AS "Parent Kit Line Id",
       CASE TransactionLines."Fulfillable"       
            WHEN 'T' THEN 'Yes'
            ELSE 'No'
        END                                                                AS "Fulfillable Item",
       CASE Transactions."Record Type"
            WHEN 'creditmemo' THEN NULL
            ELSE -TransactionLines."Quantity"
        END                                                                AS "Quantity",
       TransactionLines."Rate Amount"                                      AS "Rate Amount (TC)",
       TransactionLines."Rate Percent"                                     AS "Rate Percent",
       -Cast (TransactionLines."Foreign Amount" AS Number (10, 2))         AS "Amount (TC)",
       -Cast (TransactionLines."Net Amount" AS Number (10, 2))             AS "Net Amount (TC)",
       -AccountingLines."Amount"                                           AS "Amount (LC)",
       -AccountingLines."Net Amount"                                       AS "Net Amount (LC)",
       AccountingLines."Debit"                                             AS "Debit (LC)",
       AccountingLines."Credit"                                            AS "Credit (LC)"
  FROM 
       {{ ref('ns_ad_fact_transaction') }} AS Transactions
       
       /* this view only cares about transactions pertaining to a customer */
       INNER JOIN {{ ref('ns_ad_dim_customer') }} AS Customers
          ON Customers."ID Customer" = Transactions."Transaction Entity"
         AND Customers."Representing Subsidiary" IS NULL
          
       INNER JOIN {{ ref('ns_ad_fact_transaction_line') }} AS TransactionLines
          ON TransactionLines."Transaction" = Transactions."ID Transaction"
         --  AND TransactionLines."Deleted" = 'F'
       
       INNER JOIN {{ ref('ns_ad_fact_transaction_accounting_line') }} AS AccountingLines
          ON AccountingLines."Transaction" = Transactions."ID Transaction"
         AND AccountingLines."Transaction Line" = TransactionLines."ID"

       INNER JOIN {{ ref('ns_ad_dim_account') }} AS Accounts
          ON Accounts."ID" = AccountingLines."Account"

       INNER JOIN {{ ref('ns_ad_dim_accounting_period') }} AS Periods
          ON Periods."ID Accounting Period" = Transactions."Posting Period"

        LEFT JOIN {{ ref('ns_ad_dim_currency') }} AS Currencies
          ON Currencies."ID Currency" = Transactions."Currency"
          
        LEFT JOIN {{ ref('ns_ad_fact_transaction') }} AS SourceTransactions
          ON SourceTransactions."ID Transaction" = TransactionLines."Created From"     
 WHERE 
       (
        (
         Transactions."Record Type" in ('invoice', 'creditmemo', 'cashsale')
         AND 
         NOT TransactionLines."Item Type" in ('TaxItem', 'TaxGroup', 'Subtotal')
        )
        OR
        (
         Transactions."Record Type" = 'customerpayment'
         AND
         Accounts."Account Type" = 'Income'
        )
       )
   -- payment records don't have items
   AND Coalesce (TransactionLines."Assembly Component", 'F') = 'F'
   AND Coalesce (TransactionLines."Item", '1') <> 3704 -- data-migration item should be excluded.
   AND TransactionLines."Main Line" = 'F'
   AND Transactions."Posting Transaction" = 'T'
   AND Transactions."Deleted" = 'F'