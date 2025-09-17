{{config(schema='STAGING',enabled=true)}}

WITH  OpenOrders 
  AS (

SELECT 
       Transactions."ID Transaction"                                        AS "Id",
       Transactions."Transaction ID"                                        AS "Sales Order",
       Transactions."Created Date"::Date                                    AS "Created On Date",
       Transactions."Transaction Date"::Date                                AS "Transaction Date",
       TransactionLines."Subsidiary"                                        AS "Subsidiary Id",
       Transactions."Cset Bpro Region"                                      AS "Planning Region Id",
       Transactions."Transaction Entity"                                    AS "Customer Id",
       Transactions."Employee"                                              AS "Transaction Salesperson Id",
       Transactions."Partner"                                               AS "Transaction Partner Id",
       Transactions."Approval Process Id"                                   AS "Approval Process Id",
       Transactions."Approval Process Stage"                                AS "Approval Process Stage",
       CASE Transactions."Receipt Approval" 
            WHEN 'T' THEN 'Approved'
            ELSE 'Pending'
       END                                                                  AS "Approval Process Status", 
       Coalesce (       
            Transactions."Partner",     
            Transactions."Employee"     
       )                                                                    AS "Transaction Owner Id",
       Coalesce (       
            TransactionLines."Inventory Location",      
            TransactionLines."Inventory Reporting Location"     
       )                                                                    AS "Inventory Location Id",
       Transactions."Other Ref Number"                                      AS "Customer PO Number",
       Coalesce (
          TransactionLines."Requested Date",
          Transactions."Created Date"
       )::Date                                                              AS "Supply Required By Date",
       TransactionLines."Expected Ship Date"::Date                          AS "Expected Ship Date",
       TransactionLines."Expected Delivery Date"::Date                      AS "Expected Delivery Date",             
       Transactions."Last Modified Date"                                    AS "Last Modified Date and Time",
       CASE Transactions."Ship Complete"
            WHEN 'T' THEN 'Ship Complete'
            ELSE '' 
        END                                                                 AS "Ship Complete",
       Transactions."Terms Transaction"                                     AS "Payment Terms Id",
       Transactions."Terms Name"                                            AS "Payment Terms",
       Transactions."Incoterms"                                             AS "Incoterms",
       Transactions."Record Type"                                           AS "Record Type",
       Transactions."Type" || '.' || Transactions."Status"                  AS "Status Key",
       CASE WHEN Coalesce (
                    TransactionLines."Requested Date",
                    Transactions."Created Date"
                 ) < CURRENT_TIMESTAMP
                 THEN 'Past Requested Date'
                 ELSE 'Future Requested Date'
        END                                                                 AS "Open Order Status",
       Transactions."Integration Status ID"                                 AS "Integration Status Id",
       Transactions."Integration Status"                                    AS "Integration Status",
       Transactions."ID Transaction" || '.' || TransactionLines."ID"        AS "Line Key",
       TransactionLines."Line Sequence Number"                              AS "Line Sequence Number",
       Currencies."Name"                                                    AS "Transaction Currency",
       AccountingLines."Exchange Rate"                                      AS "Exchange Rate to Local Currency",
       TransactionLines."Subsidiary" || '.' ||          
            Transactions."Posting Period"                                   AS "Consolidated Rate Id",
       TransactionLines."Item"                                              AS "Item Id",
       TransactionLines."Item Type"                                         AS "Item Type",
       TransactionLines."Kit Component"                                     AS "Kit Component",
       TransactionLines."Kit Member Of"                                     AS "Kit Member Of",
       TransactionLines."Fulfillable"                                       AS "Fulfillable Item",
       -TransactionLines."Quantity"                                         AS "Quantity Ordered",
       TransactionLines."Quantity Committed"                                AS "Quantity Committed",
       NullIf (TransactionLines."Quantity Allocated", 0)                    AS "Quantity Allocated",
       NullIf (-TransactionLines."Quantity"
                    - TransactionLines."Quantity Picked",
               0
       )                                                                    AS "Quantity Open",
       NullIf (TransactionLines."Quantity Picked", 0)                       AS "Quantity Picked",
       NullIf (TransactionLines."Quantity Ship Receive", 0)                 AS "Quantity Shipped",
       NullIf (
               TransactionLines."Quantity Picked" 
                    - TransactionLines."Quantity Ship Receive",
               0
       )                                                                    AS "Quantity in Fulfillment",
       NullIf (TransactionLines."Quantity Billed", 0)                       AS "Quantity Billed",
       NullIf (TransactionLines."Quantity Backordered", 0)                  AS "Quantity Back Ordered (Transaction Line)",
       CASE TransactionLines."Fulfillable"
            WHEN 'F' THEN NULL
            ELSE NullIf (-TransactionLines."Quantity"
                              - TransactionLines."Quantity Ship Receive"
                              - Coalesce (
                                   TransactionLines."Quantity Committed",
                                   0
                              ),
                         0
                 )
        END                                                                 AS "Quantity Uncommitted",
       TransactionLines."Net Amount"        
            / NullIf (TransactionLines."Quantity", 0)                       AS "Net Unit Value (TC)",
       AccountingLines."Net Amount"         
            / NullIf (TransactionLines."Quantity", 0)                       AS "Net Unit Value (LC)",
       -TransactionLines."Foreign Amount"::Number (10, 2)                   AS "Amount (TC)",
       -AccountingLines."Amount"                                            AS "Amount (LC)",
       -TransactionLines."Net Amount"::Number (10, 2)                       AS "Net Amount (TC)",
       -AccountingLines."Net Amount"                                        AS "Net Amount (LC)"
  
  FROM 
       {{ ref('ns_ad_fact_transaction') }} AS Transactions
  
       INNER JOIN {{ ref('ns_ad_fact_transaction_line') }} AS TransactionLines
          ON TransactionLines."Transaction" = Transactions."ID Transaction"
         -- AND TransactionLines."Deleted" = false
       
       INNER JOIN {{ ref('ns_ad_fact_transaction_accounting_line') }} AS AccountingLines
          ON AccountingLines."Transaction" = Transactions."ID Transaction"
         AND AccountingLines."Transaction Line" = TransactionLines."ID"
       
       INNER JOIN {{ ref('ns_ad_dim_currency') }} AS Currencies
          ON Currencies."ID" = Transactions."Currency"

 WHERE 
       Transactions."Record Type" = 'salesorder'
   AND TransactionLines."Main Line" = 'F'
   AND NOT TransactionLines."Item Type" in ('TaxItem', 'TaxGroup', 'Subtotal', 'ShipItem')
   AND NOT (TransactionLines."Kit Member Of" IS NOT NULL AND TransactionLines."Kit Component" = 'F')
   AND (-TransactionLines."Quantity" - TransactionLines."Quantity Billed") > 0
   AND NOT Transactions."Status" in ('C', 'G', 'H')
   AND TransactionLines."Is Closed" <> 'T'
   AND Transactions."Deleted" = false
)

SELECT *,
       Sum (Coalesce ("Quantity Uncommitted", 0)) 
          OVER (PARTITION BY "Item Id", "Inventory Location Id"
          ORDER BY "Supply Required By Date")                               AS "Quantity Uncommitted Running Total",
       "Item Id" || '.' || Coalesce ("Inventory Location Id", '-1')         AS "Item Inventory Location Key"
  FROM OpenOrders